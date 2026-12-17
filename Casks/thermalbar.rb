cask "thermalbar" do
  version "2.1.0"
  sha256 "35585ab68d40970eab7ad89193b09a3495ae63501c74eaf9c63e48d4a0606cc6"

  url "https://github.com/evilork/thermalbar/releases/download/v#{version}/ThermalBar-#{version}.zip"
  name "ThermalBar"
  desc "Menu bar monitor for temperature, power, memory pressure and throttling"
  homepage "https://github.com/evilork/thermalbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ThermalBar.app"

  uninstall launchctl: "com.evilork.thermalbar",
            quit:      "com.evilork.thermalbar"

  zap trash: [
    "~/.config/thermalbar",
    "~/Library/Application Support/ThermalBar",
    "~/Library/Preferences/com.evilork.thermalbar.plist",
  ]
end
