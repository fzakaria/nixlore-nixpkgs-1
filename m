From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Mon, 16 Jun 2025 15:59:52 +0000
Message-ID: <380546.c2977195207@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#issuecomment-2977195207
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380546`
Commit: `66c79c4ed2789aa526982c0b401373898a058158`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- open-stage-control
- vrcx

  :x: 2 packages failed to build:

- authentik
- ddm

  :white_check_mark: 117 packages built:

- affine
- antares
- antimatter-dimensions
- anytype
- appium-inspector
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- bruno
- camunda-modeler
- caprine
- chatd
- cherry-studio
- chromedriver
- chromium
- chromium.sandbox
- decktape
- deltachat-desktop
- drawio
- drawio-headless
- electron
- electron_34
- electron_36
- element-desktop
- ente-desktop
- equibop
- fast-cli
- fcast-receiver
- feishin
- flaci
- flaresolverr
- freetube
- gdlauncher-carbon
- geogebra6
- gfn-electron
- gitify
- goofcord
- google-chat-linux
- google-lighthouse
- gotenberg
- grafana-kiosk
- gridtracker2
- html2pdf
- httptoolkit
- jitsi-meet-electron
- kando
- koodo-reader
- kopia-ui
- kuro
- legcord
- logseq
- lx-music-desktop
- marktext
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- mqtt-explorer
- netron
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- penpot-desktop
- percollate
- pocket-casts
- podman-desktop
- pritunl-client
- puppeteer-cli
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- revolt-desktop
- ride
- rstudio
- rstudioWrapper
- selendroid
- selenium-server-standalone
- sharedown
- shogihome
- sieve-editor-gui
- signal-desktop
- single-file-cli
- sitespeed-io
- siyuan
- slacky
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- trilium-next-desktop
- uivonim
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- voicevox
- vscode-extensions.yzane.markdown-pdf
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- whalebird
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator
- zulip

---

~~~bash
# nix-build -A nixosTests.chromium
/nix/store/2m0pb370wk8g484n6zpik1cyf1nnz2kc-vm-test-run-chromium-stable
~~~

`ddm` uses `requireFile`, so it failing to build is expected.
`authentik` has been broken for at least two weeks on `master`, so this is also expected and not a new breakage.
