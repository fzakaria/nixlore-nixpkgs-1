From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Sat, 11 Jan 2025 17:22:39 +0000
Message-ID: <371189.c2585348557@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2585348557
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything appears to build on `x86_64-linux`.

The diff between the bin and source variants comes down to timestamps, slightly different variables and ordering in `node_headers/include/node/config.gypi` and `node_headers/include/node/node_version.h`, which is to be expected.

Well and the store paths are named `/nix/store/*-electron-unwrapped-*-headers` instead of `/nix/store/*-node-v*-headers.tar.gz`.
If that turns out to be an issue, which I don't think it will, we can always fix it in a follow-up PR.

Very happy with the outcome, thanks :)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371189`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ride

  :white_check_mark: 89 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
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
- electron_31
- electron_32
- element-desktop
- equibop
- fcast-receiver
- feishin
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
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- revolt-desktop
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
- zap-chip-gui
- zepp-simulator
- zulip
