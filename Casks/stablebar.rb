cask "stablebar" do
  version "0.22.0"
  sha256 "cd65c7fb2b0b11f94f23f32a979ba8d1643483186819adad9a819d04e1ab355c"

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
