From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron{-source,-bin,-chromedriver}: 32.3.1 -> 32.3.2, 33.4.1 -> 33.4.2, 34.2.0 -> 34.3.0
Date: Mon, 03 Mar 2025 21:25:59 +0000
Message-ID: <385597.c2695589957@nixpkgs.nixlore.dev>
In-Reply-To: <385597@nixpkgs.nixlore.dev>
References: <385597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385597#issuecomment-2695589957
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385597`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ddm
- follow
- podman-desktop

  :white_check_mark: 106 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- catalyst-browser
- chatd
- cherry-studio
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron-bin, electron_34, electron_34-bin)
- electron-chromedriver (electron-chromedriver_34)
- electron-chromedriver_32
- electron-chromedriver_33
- electron-fiddle
- electron_32
- electron_32-bin
- electron_33
- electron_33-bin
- element-desktop
- equibop
- fcast-receiver
- feishin
- flaci
- freetube
- gdlauncher-carbon
- gfn-electron
- gitify
- goofcord
- google-chat-linux
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- itch
- jitsi-meet-electron
- kando
- koodo-reader
- kuro
- legcord
- lx-music-desktop
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- netron
- nix-tour
- obsidian
- open-stage-control
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- penpot-desktop
- pocket-casts
- pritunl-client
- proton-pass
- protonmail-desktop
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
- sharedown
- sieve-editor-gui
- siyuan
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- trilium-next-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- vesktop
- vieb
- voicevox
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

All the different `electron` versions and variants start under Wayland/Sway.
Their `chrome://gpu` look sane too.
`element-desktop` also appears to work.

`follow` and `podman-desktop` are already broken on master.
`ddm` uses `src = requireFile` and I won't be doing that.

So no obvious new breakages.
