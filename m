From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Sat, 13 Apr 2024 15:35:41 +0000
Message-ID: <293063.r1999303011@nixpkgs.nixlore.dev>
In-Reply-To: <293063@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#pullrequestreview-1999303011
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 293063` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- clockify
- electron-fiddle
- electron_24
- electron_24-bin
- itch

  2 packages failed to build:

- authy
- redisinsight

  84 packages built:

- affine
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
- electron-bin (electron_29-bin)
- electron_27
- electron_27-bin
- electron_28
- electron_28-bin
- element-desktop
- element-desktop-wayland
- fast-cli
- feishin
- freetube
- headset
- heroic
- heroic-unwrapped
- jitsi-meet-electron
- kuro
- logseq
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
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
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

~~~bash
# git describe --abbrev=40
24.05-pre-59795-g6bffef7a1a02608183e05b19294068d01af22075
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/ci595gqcqa0v1wvd3fjggvqlyfc5q06a-vm-test-run-chromium-stable
/nix/store/282lpy974sm153invsa0qnh55dfmzs9a-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
