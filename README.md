# homebrew-stimmwerk

Homebrew-Tap für [Stimmwerk](https://github.com/fidpa/stimmwerk), die lokale deutsche
Sprachausgabe für Claude Code als App in der Menüleiste. Nur Apple Silicon, ab macOS 15.

## Installation

```bash
brew tap fidpa/stimmwerk
brew trust --tap fidpa/stimmwerk
brew install --cask stimmwerk
```

`brew trust` braucht Homebrew ab Version 7: Casks aus Taps außerhalb von Homebrew lädt es erst,
wenn man ihnen vertraut.

Danach Stimmwerk aus dem Ordner Programme starten; die App führt durch die Einrichtung.

## Aktualisieren und entfernen

```bash
brew upgrade --cask stimmwerk
```

Vor dem Entfernen im Menü von Stimmwerk „Gesprächsmodus, Entfernen …“ wählen, dann:

```bash
brew uninstall --cask stimmwerk
```

`--zap` löscht zusätzlich die Einstellungen der App. Die Sprachmodelle im Cache von Hugging Face
(`~/.cache/huggingface`), das Protokoll und die Einstellungsdatei unter `~/.config/stimmwerk`
bleiben, weil ein Klon des Repos sie mitbenutzt.

## Wartung

`version` und `sha256` in `Casks/stimmwerk.rb` setzt der Workflow `release.yml` im Repo
fidpa/stimmwerk bei jeder Release. Alles andere wird nur von Hand geändert und danach mit
`brew style` und `brew audit --cask --strict --online` geprüft.
