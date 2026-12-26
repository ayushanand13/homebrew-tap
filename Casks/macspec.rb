cask "macspec" do
  version "0.3.0"
  sha256 "b43f0a1a3331d897a74f54e75fd95e4da09bc31c94c84b8efd39d2e349593d00"

  url "https://macspec.kascaded.com/download/MacSpec-#{version}.dmg"
  name "MacSpec"
  desc "System and developer inspector"
  homepage "https://macspec.kascaded.com/"

  livecheck do
    url "https://macspec.kascaded.com/api/releases/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "MacSpec.app"
  binary "#{appdir}/MacSpec.app/Contents/MacOS/macspec-cli"

  uninstall launchctl: "com.kascaded.macspec",
            quit:      "com.kascaded.macspec"

  zap trash: [
    "~/Library/Application Support/MacSpec",
    "~/Library/Caches/MacSpec",
    "~/Library/LaunchAgents/com.kascaded.macspec.plist",
  ]

  caveats <<~EOS
    The first time you open MacSpec, macOS says it can't check the app.
    Open System Settings > Privacy & Security, scroll down and press Open Anyway.
  EOS
end
