cask "tailmux-app" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/GrowlyX/tailmux/releases/download/v#{version}/tailmux_#{version}_universal.dmg"
  name "tailmux"
  desc "Be on many Tailscale tailnets at once"
  homepage "https://github.com/GrowlyX/tailmux"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "tailmux.app"
  binary "#{appdir}/tailmux.app/Contents/MacOS/tailmux"

  uninstall launchctl: "com.github.growlyx.tailmux",
            quit:      "com.github.growlyx.tailmux.bar"

  zap delete: [
        "/Library/Logs/tailmux.log",
        "/usr/local/etc/tailmux",
        "/usr/local/var/lib/tailmux",
      ],
      trash:  [
        "~/Library/Caches/com.github.growlyx.tailmux.bar",
        "~/Library/HTTPStorages/com.github.growlyx.tailmux.bar",
        "~/Library/Preferences/com.github.growlyx.tailmux.bar.plist",
      ]

  caveats <<~EOS
    Open tailmux and click "Start tailmux" to install its service.
  EOS
end
