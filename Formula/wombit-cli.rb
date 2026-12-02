# Written by scripts/release/release.sh publish (D169); edit the template, not the tap.
class WombitCli < Formula
  desc "Explains what is using a Mac's disk; cleans up only when asked (open source)"
  homepage "https://wombit.app/docs/command-line-tool"
  url "https://download.wombit.app/wombit-cli-0.4.1.zip"
  version "0.4.1"
  sha256 "280410cc6a18157eec843540b6f34d67d6de9fdfda35ea457f52ef7b6a263b49"
  license "Apache-2.0"

  depends_on macos: :tahoe

  def install
    # The binary finds the rules catalog beside it, so both live in libexec.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"wombit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wombit --version")
    system bin/"wombit", "space"
  end
end
