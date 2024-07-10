From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 10 Jul 2024 06:18:00 +0000
Message-ID: <318015.c2219649956@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2219649956
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages failed to build and I had to use `--checkout commit` to avoid merge conflicts. Here is the result of a full build (took multiple hours). I have not tested all the executables of all packages, since they are too many.

@doronbehar
> Hmm ofborg timeout for kuro and koodo-reader...

These seem to have build fine for me with more time.

Full result:

Result of `nixpkgs-review pr 318015 --checkout commit` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- electron-fiddle
- micropad

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- redisinsight

  158 packages built:

- affine
- akkoma-frontends.admin-fe
- akkoma-frontends.akkoma-fe
- alice-lg
- anki
- anki.dist
- anki.doc
- anki.man
- antares
- antimatter-dimensions
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breitbandmessung
- bruno
- camunda-modeler
- codefresh
- das
- das.dist
- deltachat-desktop
- devcontainer
- discourse
- discourseAllPlugins
- drawio
- drawio-headless
- electron (electron_30)
- electron_29
- element-call
- element-desktop
- element-desktop-wayland
- element-web (element-web-unwrapped)
- fcast-receiver
- feishin
- fernglas
- fixup-yarn-lock
- freetube
- gitlab
- gitlab-ee
- gitmoji-cli
- gotify-server
- grafana-agent
- grafana-alloy
- grocy
- headset
- heroic
- heroic-unwrapped
- hydrogen-web (hydrogen-web-unwrapped)
- itch
- jitsi-meet-electron
- ki
- ki.dist
- koodo-reader
- kuro
- listmonk
- lxd-ui
- marp-cli
- mastodon
- matrix-appservice-irc
- mattermost-desktop
- mealie
- mealie.dist
- mermaid-cli
- mnemosyne
- mnemosyne.dist
- morgen
- muzika
- nix-tour
- node-hp-scan-to
- obsidian
- open-stage-control
- outline
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- passky-desktop
- peertube
- peertube.cli
- peertube.runner
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- picosnitch
- picosnitch.dist
- podman-desktop
- postlight-parser
- powerdns-admin
- pritunl-client
- proton-pass
- protonmail-desktop
- pxder
- python311Packages.dash
- python311Packages.dash-bootstrap-components
- python311Packages.dash-bootstrap-components.dist
- python311Packages.dash.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- quickwit
- r2modman
- ratman
- revolt-desktop
- ride
- rmfakecloud
- sapling
- sapling.dist
- sharedown
- shepherd
- siyuan
- spectral-language-server
- standardnotes
- stretchly
- super-productivity
- tandoor-recipes
- teams-for-linux
- teleport (teleport_15)
- teleport.client (teleport_15.client)
- teleport_14
- teleport_14.client
- terra-station
- tetrio-desktop
- textlint-rule-abbr-within-parentheses
- textlint-rule-common-misspellings
- textlint-rule-en-max-word-count
- textlint-rule-max-comma
- textlint-rule-no-start-duplicated-conjunction
- textlint-rule-period-in-list-item
- textlint-rule-preset-ja-technical-writing
- textlint-rule-unexpanded-acronym
- textlint-rule-write-good
- thedesk
- thelounge
- threema-desktop
- tilt
- treedome
- uhk-agent
- uhk-udev-rules
- uivonim
- vercel-pkg
- vesktop
- vieb
- vim-language-server
- webcord
- webcord-vencord
- webtorrent_desktop
- xplorer
- yaml-language-server
- yarnBuildHook
- yarnConfigHook
- your_spotify
- youtube-music
- ytdownloader
