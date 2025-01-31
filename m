From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron_34{,-bin,chromedriver}: init at 34.0.2, electron: 33 -> 34
Date: Fri, 31 Jan 2025 20:46:52 +0000
Message-ID: <376770.c2628371609@nixpkgs.nixlore.dev>
In-Reply-To: <376770@nixpkgs.nixlore.dev>
References: <376770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376770#issuecomment-2628371609
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376770`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist

  :white_check_mark: 71 packages built:

- affine-bin
- antares
- antimatter-dimensions
- bilibili
- bitwarden-directory-connector
- blockbench
- bruno
- camunda-modeler
- caprine
- chatd
- drawio
- drawio-headless
- electron
- electron-chromedriver
- electron-chromedriver_33
- electron_33
- electron_33-bin
- equibop
- falkor
- fcast-receiver
- follow
- freetube
- gdlauncher-carbon
- geogebra6
- gfn-electron
- gitify
- goofcord
- google-chat-linux
- headset
- httptoolkit
- itch
- jitsi-meet-electron
- kando
- koodo-reader
- kuro
- marktext
- mqtt-explorer
- nix-tour
- obsidian
- open-stage-control
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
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
- webtorrent_desktop
- yandex-music
- youtube-music
- ytdownloader
- zepp-simulator

No new obvious build breakages on `x86_64-linux` anymore and `electron` itself starts (which isn't much but still).

I will not test for runtime breakages.
If we end up getting reports then this is on the maintainers of those packages for not pinning their electron major version.

At any rate, thanks everyone :)
