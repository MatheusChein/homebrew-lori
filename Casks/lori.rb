# Homebrew Cask for Lori.
#
# This copy is the source of truth. The published copy lives in the public tap repo
# `MatheusChein/homebrew-lori` at `Casks/lori.rb`; users install with:
#
#     brew install --cask matheuschein/lori/lori
#
# Per release: set `version` and `sha256` (release.sh prints the sha256), then copy
# this file to the tap and push it. The dmg is served from the versioned URL below,
# which release.sh publishes under site/download/.
cask "lori" do
  version "0.5.0"
  sha256 "284d8fde8c8732a22101ccbb5b5e93143cbeb638a6c417e87d28d233ac6118be"

  url "https://lori-app.sh/download/v#{version}/Lori.dmg"
  name "Lori"
  desc "Lightweight terminal intellisense overlay for macOS"
  homepage "https://lori-app.sh"

  # The app updates itself via Sparkle, so `brew upgrade` should not fight it.
  auto_updates true

  # Let `brew livecheck` discover new versions from the Sparkle feed.
  livecheck do
    url "https://lori-app.sh/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :ventura # Lori needs macOS 13+

  app "Lori.app"

  caveats <<~EOS
    Lori runs in the menu bar (no Dock icon).

    To finish setup, open Lori → Preferences → Setup and:
      • Grant Accessibility (so the popup can follow your cursor), and
      • Add the shell integration for fish or zsh (one click, no terminal).

    Then open a new terminal tab.
  EOS

  uninstall quit: "com.matheuschein.lori"

  # `brew uninstall --cask --zap lori` also removes these. The shell-config line is
  # NOT touched here (editing dotfiles from a cask is unsafe): remove it from
  # Lori → Preferences → Setup → Remove before uninstalling.
  zap trash: [
    "~/Library/Preferences/com.matheuschein.lori.plist",
    "~/Library/Application Support/Lori",
  ]
end
