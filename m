From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Wed, 06 Mar 2024 18:00:41 +0000
Message-ID: <293251.c1981482495@nixpkgs.nixlore.dev>
In-Reply-To: <293251@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#issuecomment-1981482495
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is happy :)

Just one more thing:
You need to squash/rebase your last commit into your first commit.
As per our [commit conventions](https://github.com/NixOS/nixpkgs/blob/58ae79ea707579c40102ddf62d84b902a987c58b/CONTRIBUTING.md#commit-conventions) we don't have "fix up" commits but rather just rebase and force push all the time.

I'll mark your PR as draft until that's done, so if the rebase goes sideways (happens from time to time), GitHub won't mass-ping all codeowners.

If you need help or have questions let me know.

PS: Do you want this change to be backported to `23.11` stable as well?

---

Result of `nixpkgs-review pr 293251` run on x86_64-linux [1]([github.com/Mic92/nixpkgs-review](https://github.com/Mic92/nixpkgs-review))

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- redisinsight

  73 packages built:

- authy
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- bruno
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
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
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
- youtube-music
