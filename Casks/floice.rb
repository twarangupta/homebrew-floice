cask "floice" do
  version :latest
  sha256 :no_check

  url "https://github.com/twarangupta/floice/releases/latest/download/Floice-Mac.dmg",
      verified: "github.com/twarangupta/floice/"
  name "Floice"
  desc "Voice typing: hold a key, speak, and your words are pasted where you type"
  homepage "https://github.com/twarangupta/floice"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Floice.app"

  uninstall launchctl: "app.floice.login",
            quit:      "app.floice"

  zap trash: [
    "~/Library/Application Support/Floice",
    "~/Library/LaunchAgents/app.floice.login.plist",
  ]

  caveats <<~EOS
    The first time, macOS may say "Floice" Not Opened. Click Done, then open
    System Settings > Privacy & Security and click "Open Anyway" next to Floice.
    Then allow Accessibility when asked. Floice updates itself from its menu.
  EOS
end
