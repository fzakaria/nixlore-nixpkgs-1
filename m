From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: prevent automatic Widevine DRM download
Date: Thu, 09 May 2024 14:48:28 +0000
Message-ID: <310209.c2102812813@nixpkgs.nixlore.dev>
In-Reply-To: <310209@nixpkgs.nixlore.dev>
References: <310209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310209#issuecomment-2102812813
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310209` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- itch

  1 package failed to build:

- redisinsight

  89 packages built:

- affine
- antares
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breitbandmessung
- bruno
- camunda-modeler
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_29)
- electron_27
- electron_28
- electron_30
- element-desktop
- element-desktop-wayland
- fast-cli
- fcast-receiver
- feishin
- freetube
- grafana-kiosk
- headset
- heroic
- heroic-unwrapped
- jitsi-meet-electron
- koodo-reader
- kuro
- logseq
- lx-music-desktop
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- micropad
- morgen
- nix-tour
- obsidian
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- passky-desktop
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
- protonmail-desktop
- puppeteer-cli
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- r2modman
- revolt-desktop
- sharedown
- single-file-cli
- sitespeed-io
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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- whalebird
- youtube-music
- ytdownloader

~~~shell
# git describe --abbrev=40
24.05-pre-72131-gd5c611fcf504321442bd91b19b3dea7e20f468e7
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/h1q6hnvsjfqfzd7vhjk8dlng5i2difbv-vm-test-run-chromium-stable
/nix/store/inlc3b5asmi4lm4mr3y0mar818289wpv-vm-test-run-chromium-ungoogled
~~~
