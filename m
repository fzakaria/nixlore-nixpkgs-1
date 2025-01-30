From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron_34{,-bin,chromedriver}: init at 34.0.2, electron: 33 -> 34
Date: Thu, 30 Jan 2025 22:09:30 +0000
Message-ID: <376770.r2585160628@nixpkgs.nixlore.dev>
In-Reply-To: <376770@nixpkgs.nixlore.dev>
References: <376770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2585160628
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376770`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- mattermost-desktop
- podman-desktop
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist

  :white_check_mark: 66 packages built:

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
- electron (electron-bin ,electron_34 ,electron_34-bin)
- electron-chromedriver (electron-chromedriver_34)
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

`python312Packages.mkdocs-drawio-exporter` and `python313Packages.mkdocs-drawio-exporter` have been failing to build for a while on `master`, so not a new breakage caused by this PR.

The `mattermost-desktop` and `podman-desktop` build failures on the other hand are new breakages.

And of course there may be other more silent failures e.g. stuff that builds but no longer starts or has other very specific failure pattern.

cc @jokogr and @liff for `mattermost-desktop` and @booxter and @panda2134 for `podman-desktop`: Please fix your build *and* pin electron to a known working major version instead of relying on whatever version the ever-moving unversioned `electron` currently has.

@ImUrX https://github.com/electron/electron/releases/tag/v34.0.2 has been released in the meantime. Feel free to add either add two more commits for `electron_34` and `electron-chromedriver_34` or amend your init commits :)

Thanks :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
