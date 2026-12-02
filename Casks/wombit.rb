# Written by scripts/release/release.sh publish (D169); edit the template, not the tap.
cask "wombit" do
  version "1.2.1"
  sha256 "6c6c75f6e8225d1300936c222f593db0cedcdd7d6754b7d50ec9de65bd13ea6f"

  url "https://download.wombit.app/Wombit-#{version}.dmg"
  name "Wombit"
  desc "Explains what is using the disk, and clears it safely"
  homepage "https://wombit.app/"

  livecheck do
    url "https://wombit.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Wombit.app"

  # The helper and the menu bar item, when the person set them up.
  uninstall launchctl: [
              "com.rohitsaluja.wombit.agent",
              "com.rohitsaluja.wombit.helper",
            ],
            quit:      [
              "com.rohitsaluja.wombit",
              "com.rohitsaluja.wombit.agent",
            ]

  zap trash: [
    "/Library/Application Support/com.rohitsaluja.wombit.helper",
    "~/Library/Application Support/com.rohitsaluja.wombit",
    "~/Library/Caches/com.rohitsaluja.wombit",
    "~/Library/HTTPStorages/com.rohitsaluja.wombit",
    "~/Library/Preferences/com.rohitsaluja.wombit.agent.plist",
    "~/Library/Preferences/com.rohitsaluja.wombit.plist",
  ]
end
