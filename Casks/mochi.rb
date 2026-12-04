# Template for the Homebrew cask. The release workflow fills in 0.1.1 and
# a1438dafe785db6b3dab3b08290ae80e6906d1d4ff6e8c353455fd06424836ca and publishes it to github.com/moneytosms/homebrew-tap, so users run:
#   brew install --cask moneytosms/tap/mochi
cask "mochi" do
  version "0.1.1"
  sha256 "a1438dafe785db6b3dab3b08290ae80e6906d1d4ff6e8c353455fd06424836ca"

  url "https://github.com/moneytosms/mochi/releases/download/v#{version}/Mochi.dmg"
  name "Mochi"
  desc "Cute menu bar break buddy for your eyes, neck and legs"
  homepage "https://github.com/moneytosms/mochi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Mochi.app"

  # Mochi isn't notarized yet, so clear the quarantine flag to let it open normally.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mochi.app"]
  end

  uninstall quit:       "dev.moneytosms.mochi",
            login_item: "Mochi"

  zap trash: "~/Library/Preferences/dev.moneytosms.mochi.plist"

  caveats <<~EOS
    Mochi lives in your menu bar (and Dock). Open it once from Applications to get started.
  EOS
end
