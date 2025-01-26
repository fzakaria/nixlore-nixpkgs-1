From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron{-source,-bin,-chromedriver}: 32.2.8 -> 32.3.0, 33.3.1 -> 33.3.2
Date: Sun, 26 Jan 2025 18:11:23 +0000
Message-ID: <376745.c2614533633@nixpkgs.nixlore.dev>
In-Reply-To: <376745@nixpkgs.nixlore.dev>
References: <376745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376745#issuecomment-2614533633
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376745`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist

  :white_check_mark: 88 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- appium-inspector
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- bruno
- camunda-modeler
- caprine
- catalyst-browser
- chatd
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_33)
- electron-bin (electron_33-bin)
- electron-chromedriver (electron-chromedriver_33)
- electron-chromedriver_32
- electron_32
- electron_32-bin
- element-desktop
- equibop
- fcast-receiver
- follow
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
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- open-stage-control
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- r2modman
- redisinsight
- revolt-desktop
- ride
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
- uhk-agent
- uhk-udev-rules
- uivonim
- vesktop
- vieb
- voicevox
- webcord
- webcord-vencord
- webtorrent_desktop
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zepp-simulator
- zulip

The `python31{2,3}Packages.mkdocs-drawio-exporter` failure is unrelated and is happening on `master` as well.

Can attest that `electron_32` and `electron_33` open on `x86_64-linux` on Wayland and that `element-desktop` works.
