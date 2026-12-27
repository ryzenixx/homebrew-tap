cask "proxmoxbar" do
  version "3.0.3"
  sha256 "3ef689dcf0b8d5cc7abd07e029cb3913432cce0ac81e9c0b3e1f54e2b7260741"

  url "https://github.com/ryzenixx/proxmoxbar-macos/releases/download/v#{version}/ProxmoxBar.dmg"
  name "ProxmoxBar"
  desc "Menu bar app for monitoring and controlling Proxmox VE"
  homepage "https://github.com/ryzenixx/proxmoxbar-macos"

  livecheck do
    url "https://raw.githubusercontent.com/ryzenixx/proxmoxbar-macos/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ProxmoxBar.app"

  zap trash: [
    "~/Library/Application Scripts/DL58RM98AN.group.com.proxmoxbar.app",
    "~/Library/Application Scripts/com.proxmoxbar.app",
    "~/Library/Application Support/com.proxmoxbar.app",
    "~/Library/Caches/com.proxmoxbar.app",
    "~/Library/Caches/com.proxmoxbar.app.sparkle",
    "~/Library/Group Containers/DL58RM98AN.group.com.proxmoxbar.app",
    "~/Library/HTTPStorages/com.proxmoxbar.app",
    "~/Library/Preferences/com.proxmoxbar.app.plist",
    "~/Library/WebKit/com.proxmoxbar.app",
  ]
end
