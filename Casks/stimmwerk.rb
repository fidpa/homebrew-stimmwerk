# Cask für Stimmwerk: lokale deutsche Sprachausgabe für Claude Code als App in der Menüleiste.
#
# Installation: brew install --cask fidpa/stimmwerk/stimmwerk
#
# version und sha256 setzt release.yml im Repo fidpa/stimmwerk (Job „Cask im Tap nachziehen“)
# bei jeder Release; alles andere hier wird nur von Hand geändert. Die url muss zum Namen des
# Assets passen (Stimmwerk-X.Y.Z.dmg), sonst bricht der Job ab.

cask "stimmwerk" do
  version "0.27.0"
  sha256 "2b8c985cef3731c7be604d9a5d5a743d3c9dd649d51fc403568e94ab7a5d6533"

  url "https://github.com/fidpa/stimmwerk/releases/download/v#{version}/Stimmwerk-#{version}.dmg"
  name "Stimmwerk"
  desc "Lokale deutsche Sprachausgabe für Claude Code"
  homepage "https://github.com/fidpa/stimmwerk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Stimmwerk.app"

  uninstall quit: "io.github.fidpa.stimmwerk"

  # Nur was allein der App gehört: Cache, Protokoll, Einstellungen und die Modelle von Hugging
  # Face teilt sie mit einem Klon des Repos
  zap trash: "~/Library/Preferences/io.github.fidpa.stimmwerk.plist"

  caveats <<~EOS
    Vor dem Deinstallieren im Menü von Stimmwerk „Gesprächsmodus, Entfernen …“ wählen.
    Sonst bleiben die Einträge in den Einstellungen von Claude Code; sie enden dann still.
  EOS
end
