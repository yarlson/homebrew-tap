# Rendered by .github/workflows/release.yml on each tag and pushed to
# yarlson/homebrew-tap. Edit this template, not the tap copy.
cask "vindu" do
  version "0.9.1"
  sha256 "047bb9b92df3b484ae940a8ca7f06f03445ceca0aedb8d07e370c500047653f2"

  url "https://github.com/yarlson/vindu/releases/download/v0.9.1/Vindu-v0.9.1-macos-universal.dmg"
  name "Vindu"
  desc "Dynamic tiling window manager"
  homepage "https://github.com/yarlson/vindu"

  depends_on macos: ">= :sequoia"

  app "Vindu.app"
  binary "#{appdir}/Vindu.app/Contents/MacOS/vinductl"

  uninstall launchctl: [
              "com.vindu.daemon",
              "homebrew.mxcl.vindu",
            ],
            quit:      "dev.yarlson.vindu"

  zap trash: [
    "~/Library/Logs/vindu",
    "~/Library/Preferences/dev.yarlson.vindu.plist",
  ]
end
