From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add `--enable-wayland-ime` flag to all Electron packages that uses `NIXOS_OZONE_WL`
Date: Thu, 28 Nov 2024 01:58:47 +0000
Message-ID: <358620.c2505116805@nixpkgs.nixlore.dev>
In-Reply-To: <358620@nixpkgs.nixlore.dev>
References: <358620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358620#issuecomment-2505116805
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358620`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- logseq
- lx-music-desktop
- micropad
- passky-desktop
- whalebird

  :x: 2 packages failed to build:

- cider-2
- deltachat-desktop

  :white_check_mark: 141 packages built:

- _1password-gui
- _1password-gui-beta
- affine
- altair
- anytype
- aws-azure-login
- bazecor
- beekeeper-studio
- beeper
- betaflight-configurator
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- brave
- bruno
- caprine
- chatzone-desktop
- chromium
- chromium.sandbox
- cider
- code-cursor
- discord
- discord-canary
- discord-development
- discord-ptb
- drawio
- drawio-headless
- element-desktop
- element-desktop-wayland
- emuflight-configurator
- fast-cli
- feishin
- figma-linux
- flaresolverr
- framesh
- freetube
- github-desktop
- gitify
- gitkraken
- goofcord
- google-chrome
- gotenberg
- grafana-kiosk
- gridtracker
- httptoolkit
- icestudio
- inav-configurator
- itch
- jitsi-meet-electron
- joplin-desktop
- kando
- keybase-gui
- koodo-reader
- kuro
- legcord
- lens
- lunar-client
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- microsoft-edge
- morgen
- mqtt-explorer
- muffon
- mullvad-vpn
- multiviewer-for-f1
- netflix
- nwjs
- nwjs-sdk
- obsidian
- onlykey
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- pinegrow
- pinegrow6
- pinnwand
- pinnwand.dist
- playwright-test
- plexamp
- podman-desktop
- popcorntime
- postman
- proton-pass
- protonmail-desktop
- puppeteer-cli
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.great-tables
- python311Packages.great-tables.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- r2modman
- redact
- redisinsight
- revolt-desktop
- ride
- session-desktop
- sharedown
- signal-desktop
- single-file-cli
- sitespeed-io
- slack
- spotify
- spotifywm
- teams-for-linux
- tidal-hifi
- uhk-agent
- uhk-udev-rules
- ungoogled-chromium
- ungoogled-chromium.sandbox
- upscayl
- vhs
- vivaldi
- vscode
- vscode-extensions.yzane.markdown-pdf
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wavebox
- wayback
- wootility
- youtube-music
- ytmdesktop
- zettlr
- zulip

---
### `aarch64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- betaflight-configurator
- emuflight-configurator
- gridtracker
- icestudio
- inav-configurator
- lx-music-desktop
- micropad
- onlykey
- passky-desktop
- spotifywm
- uhk-udev-rules
- whalebird

  :x: 2 packages failed to build:

- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist

  :white_check_mark: 90 packages built:

- _1password-gui
- _1password-gui-beta
- aws-azure-login
- beekeeper-studio
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- brave
- bruno
- caprine
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- element-desktop
- element-desktop-wayland
- fast-cli
- feishin
- flaresolverr
- freetube
- github-desktop
- gitify
- goofcord
- gotenberg
- grafana-kiosk
- httptoolkit
- jitsi-meet-electron
- kando
- koodo-reader
- kuro
- legcord
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- mqtt-explorer
- mullvad-vpn
- obsidian
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- pinnwand
- pinnwand.dist
- playwright-test
- podman-desktop
- postman
- puppeteer-cli
- python311Packages.great-tables
- python311Packages.great-tables.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- r2modman
- redisinsight
- revolt-desktop
- ride
- sharedown
- signal-desktop
- single-file-cli
- sitespeed-io
- teams-for-linux
- tidal-hifi
- ungoogled-chromium
- ungoogled-chromium.sandbox
- upscayl
- vhs
- vivaldi
- vscode
- vscode-extensions.yzane.markdown-pdf
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wayback
- wootility
- youtube-music
- ytmdesktop

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- micropad
- onlykey
- passky-desktop
- uhk-udev-rules
- vscode-fhs
- vscodium-fhs

  :white_check_mark: 4 packages built:

- element-desktop-wayland
- vscode
- vscode-with-extensions
- vscodium

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- micropad
- onlykey
- passky-desktop
- uhk-udev-rules
- vscode-fhs
- vscodium-fhs

  :white_check_mark: 4 packages built:

- element-desktop-wayland
- vscode
- vscode-with-extensions
- vscodium
