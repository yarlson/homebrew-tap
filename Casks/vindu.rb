# Rendered by .github/workflows/release.yml on each tag and pushed to
# yarlson/homebrew-tap. Edit this template, not the tap copy.
cask "vindu" do
  version "0.9.0"
  sha256 "f1deb3c664227615486f471e706526ed18e46e89e23984c1b7aadb447dff9d00"

  url "https://github.com/yarlson/vindu/releases/download/v0.9.0/Vindu-v0.9.0-macos-universal.dmg"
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
