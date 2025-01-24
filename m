From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] {ungoogled-,}chromium,chromedriver: 132.0.6834.83 -> 132.0.6834.110
Date: Fri, 24 Jan 2025 13:44:50 +0000
Message-ID: <376242.c2612565919@nixpkgs.nixlore.dev>
In-Reply-To: <376242@nixpkgs.nixlore.dev>
References: <376242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376242#issuecomment-2612565919
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376242`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 39 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- flaresolverr
- gotenberg
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- pinnwand
- pinnwand.dist
- playwright-test
- puppeteer-cli
- python311Packages.great-tables
- python311Packages.great-tables.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

~~~bash
# nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/s66in5fcgqyya3ndh5y336l6irgh725k-vm-test-run-chromium-stable
/nix/store/g6njwjxb4h4knwjrg5j1ppywan69djyz-vm-test-run-chromium-ungoogled
~~~
