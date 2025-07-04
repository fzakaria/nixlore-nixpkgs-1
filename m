From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 35 -> 37
Date: Fri, 04 Jul 2025 14:55:24 +0000
Message-ID: <422425.c3036586717@nixpkgs.nixlore.dev>
In-Reply-To: <422425@nixpkgs.nixlore.dev>
References: <422425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422425#issuecomment-3036586717
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422425`
Commit: `a2e1ed5574301b4901c54b9ae161383e7a1589e5`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cherry-studio
- ddm
- gfn-electron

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
- httptoolkit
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
- webtorrent_desktop
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator

---

Error logs: `x86_64-linux`

cherry-studio
<pre>../../out/renderer/assets/emacs-lisp-4gdXY_g3.js                             779.90 kB
../../out/renderer/assets/mermaid.core-DJI03NYJ.js                           786.14 kB
../../out/renderer/assets/cytoscape.esm-C0AOj4uS.js                          948.31 kB
../../out/renderer/assets/index-_OYooXAK.js                                1,904.87 kB
../../out/renderer/assets/index-4zzb4Y7O.js                                2,639.80 kB
../../out/renderer/assets/react-D1myfBe-.js                               13,132.77 kB
✓ built in 1m 36s
  • electron-builder  version=26.0.15 os=6.12.35
  • loaded configuration  file=/build/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.1.0 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=registry-js arch=x64
  ⨯ Could not detect abi for version 37.1.0 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 37.1.0 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:146:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:111:17)</pre>

gfn-electron
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
  • electron-builder  version=25.1.8 os=6.12.35
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.1.0 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=register-scheme arch=x64
  ⨯ Could not detect abi for version 37.1.0 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 37.1.0 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:59:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>
