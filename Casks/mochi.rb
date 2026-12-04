# Template for the Homebrew cask. The release workflow fills in 0.1.2 and
# 1742d333a016179edccf7f26c50ffbdc74702f152520f7043491e15c62e57a26 and publishes it to github.com/moneytosms/homebrew-tap, so users run:
#   brew install --cask moneytosms/tap/mochi
cask "mochi" do
  version "0.1.2"
  sha256 "1742d333a016179edccf7f26c50ffbdc74702f152520f7043491e15c62e57a26"

  url "https://github.com/moneytosms/mochi/releases/download/v#{version}/Mochi.dmg"
  name "Mochi"
  desc "Cute menu bar break buddy for your eyes, neck and legs"
  homepage "https://github.com/moneytosms/mochi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mochi.app"

  # Mochi isn't notarized yet, so clear the quarantine flag to let it open normally.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "/Applications/Mochi.app"],
        must_succeed: false
  end

  uninstall quit:       "dev.moneytosms.mochi",
            login_item: "Mochi"

  zap trash: "~/Library/Preferences/dev.moneytosms.mochi.plist"

  caveats <<~EOS
    Mochi lives in your menu bar (and Dock). Open it once from Applications to get started.
  EOS
end
