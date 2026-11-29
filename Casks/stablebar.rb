cask "stablebar" do
  version "0.20.0"
  sha256 "45259b8d9c73960731975dd4e00574cb04e8d0323bf43630cf120a4a3f924f46"

  url "https://github.com/stablebox/StableBar/releases/download/v#{version}/StableBar.dmg"
  name "StableBar"
  desc "Native, configurable menu bar"
  homepage "https://stablebar.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "StableBar.app"

  # Homebrew also runs this stanza to upgrade or reinstall. --homebrew-uninstall waits until brew exits, then undoes
  # what StableBar changed on the Mac, as its own Uninstall does, only if StableBar is no longer installed.
  uninstall quit:   "org.stablebar.app",
            script: {
              executable:   "/bin/sh",
              args:         [
                "-c",
                'if [ -x "$1" ]; then exec "$1" --homebrew-uninstall; fi',
                "sh",
                "#{appdir}/StableBar.app/Contents/MacOS/StableBar",
              ],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Caches/org.stablebar.app",
    "~/Library/Caches/org.stablebar.app.sparkle",
    "~/Library/Caches/StableBar",
    "~/Library/HTTPStorages/org.stablebar.app",
    "~/Library/HTTPStorages/org.stablebar.app.binarycookies",
    "~/Library/Preferences/org.stablebar.app.plist",
  ]
end
