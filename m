From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron{-source,-bin,-chromedriver}: 32.2.7 -> 32.2.8, 33.3.0 -> 33.3.1
Date: Wed, 08 Jan 2025 14:50:42 +0000
Message-ID: <371868.c2577861928@nixpkgs.nixlore.dev>
In-Reply-To: <371868@nixpkgs.nixlore.dev>
References: <371868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371868#issuecomment-2577861928
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371868`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ride

  :white_check_mark: 88 packages built:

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
- webtorrent_desktop
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zepp-simulator
- zulip

---

`element-desktop`, `electron-source.electron_32` and `electron-source.electron_33` all start and appear to work under `x86_64-linux` (`wayland`).

The one failure (`ride`) appears to be unrelated.
`ride` fails on the latest `master` and on hydra for some while now: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ride.x86_64-linux and https://hydra.nixos.org/build/282539817
