From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 35 -> 37
Date: Sun, 13 Jul 2025 11:04:11 +0000
Message-ID: <422425.c3066973048@nixpkgs.nixlore.dev>
In-Reply-To: <422425@nixpkgs.nixlore.dev>
References: <422425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422425#issuecomment-3066973048
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422425`
Commit: `4636764b98c007e66aac9236d79ada71150c8e93`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ddm
- httptoolkit

  :white_check_mark: 78 packages built:

- affine-bin
- antares
- antimatter-dimensions
- anytype
- bilibili
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- drawio
- drawio-headless
- electron
- electron-bin
- electron-chromedriver
- equibop
- fcast-receiver
- flaci
- follow
- freetube
- gdlauncher-carbon
- gitify
- goofcord
- google-chat-linux
- headset
- itch
- ivpn-ui
- jitsi-meet-electron
- kando
- koodo-reader
- kopia-ui
- kuro
- legcord
- logseq
- marktext
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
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
- sharedown
- sieve-editor-gui
- siyuan
- splayer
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
- voicevox
- webtorrent_desktop
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator

---

Error logs: `x86_64-linux`

httptoolkit
<pre>> tsc

> httptoolkit-desktop@1.20.1 postbuild:src
> tsx ./strip-preload-map.ts

Sourcemap annotation removed from /build/source/build/preload.js
  • electron-builder  version=26.0.2 os=6.15.5
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.2.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=registry-js arch=x64
  ⨯ Could not detect abi for version 37.2.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 37.2.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/@electron/rebuild/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at get metaData (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:52:58)
    at ModuleRebuilder.alreadyBuiltByRebuild (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:57:34)
    at async Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:130:28)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>
