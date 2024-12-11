From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.11] electron{-source,-bin,-chromedriver}: updates
Date: Wed, 11 Dec 2024 15:42:51 +0000
Message-ID: <364061.c2536353163@nixpkgs.nixlore.dev>
In-Reply-To: <364061@nixpkgs.nixlore.dev>
References: <364061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364061#issuecomment-2536353163
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364061`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- yandex-music

  :white_check_mark: 85 packages built:

- affine
- antares
- antimatter-dimensions
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- bruno
- camunda-modeler
- caprine
- chatd
- drawio
- drawio-headless
- electron
- electron-bin
- electron-chromedriver
- electron-chromedriver_31
- electron-chromedriver_32
- electron_31
- electron_31-bin
- electron_32
- electron_32-bin
- element-desktop
- element-desktop-wayland
- equibop
- fcast-receiver
- feishin
- follow
- freetube
- geogebra6
- gfn-electron
- goofcord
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
- mattermost-desktop
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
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
- webcord
- webcord-vencord
- webtorrent_desktop
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui

`yandex-music` does not build, because the hash mismatch reported in #357707 and fixed in #357844 wasn't backported to `24.11` /shrug
