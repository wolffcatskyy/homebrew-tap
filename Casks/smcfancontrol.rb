cask "smcfancontrol" do
  version "2.7.4"
  sha256 "83635a9c583d587962a309a0c2a6c20a85ca3c68b33171a0299a7e5df71d28ac"

  # Existing legacy application package; Cooling CE is not included.
  # v2.7.0 is a separate source-only release. Keep the -ce artifact tag.
  url "https://github.com/wolffcatskyy/smcFanControl/releases/download/v#{version}-ce/smcFanControl_CE_#{version}.zip"
  name "smcFanControl Community Edition"
  desc "Legacy minimum fan-speed control for Intel Macs"
  homepage "https://github.com/wolffcatskyy/smcFanControl"

  depends_on arch: :x86_64

  app "smcFanControl.app"

  zap trash: [
    "~/Library/Application Support/smcFanControl",
    "~/Library/Preferences/com.eidac.smcFanControl2.plist",
    "~/Library/LaunchAgents/com.eidac.smcFanControl.plist",
  ]
end
