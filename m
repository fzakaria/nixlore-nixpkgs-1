From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use llvm 17
Date: Tue, 02 Jan 2024 17:39:16 +0000
Message-ID: <274863.r1800781208@nixpkgs.nixlore.dev>
In-Reply-To: <274863@nixpkgs.nixlore.dev>
References: <274863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274863#pullrequestreview-1800781208
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 274863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- redisinsight
- sharedown
- sitespeed-io

  64 packages built:

- authy
- bilibili
- bitwarden
- camunda-modeler
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_28)
- electron_26
- electron_27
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
- revolt-desktop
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
```bash
# git describe --abbrev=40
24.05-pre-13723-g3349a3d56d594dfe809040279af58168d7b3147e
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/9a82laaa07q1qkzx8vq1h1986vs9l7c0-vm-test-run-chromium-ungoogled
/nix/store/2s3yvmfrycz4ia89dnfqd3fvkqchhgqp-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
