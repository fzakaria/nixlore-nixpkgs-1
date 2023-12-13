From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromium: fix increased build time for non-cross-compilation builds, add `ungoogled-` prefix to `chromium-unwrapped`, move stray patches to right location
Date: Wed, 13 Dec 2023 02:39:17 +0000
Message-ID: <273752.c1853176182@nixpkgs.nixlore.dev>
In-Reply-To: <273752@nixpkgs.nixlore.dev>
References: <273752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273752#issuecomment-1853176182
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273752` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  67 packages built:

- authy
- bilibili
- bitwarden
- camunda-modeler
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_27)
- electron_26
- electron_28
- element-desktop
- element-desktop-wayland
- fast-cli
- freetube
- headset
- heroic
- heroic-unwrapped
- itch
- jitsi-meet-electron
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- micropad
- nix-tour
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
- puppeteer-cli
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- redisinsight
- revolt-desktop
- sharedown
- sitespeed-io
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- thedesk
- threema-desktop
- tutanota-desktop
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

---
```
$ git describe --abbrev=40
23.11-829-g86106d953af7f0d32679c73733723164a9863de2
$ nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/w5ksdkgniskq8ar6iyklrz93vpnwri34-vm-test-run-chromium-ungoogled
/nix/store/gbmq36bvwa9bndxxw9vz6xv2cmaz1m9k-vm-test-run-chromium-stable
```
