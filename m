From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 137.0.7151.119 -> 138.0.7204.49
Date: Wed, 25 Jun 2025 16:26:38 +0000
Message-ID: <419800.c3005401832@nixpkgs.nixlore.dev>
In-Reply-To: <419800@nixpkgs.nixlore.dev>
References: <419800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419800#issuecomment-3005401832
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419800 --skip-package sitespeed-io`
Commit: `92ee80f9e3e0d0eee40da38688468a2a59d572a6`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 35 packages built:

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
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build --system x86_64-linux -A nixosTests.chromium
/nix/store/0avvybr6v1qq8z2rvkxyhl1wfj1lp173-vm-test-run-chromium-stable

# nix-build --system aarch64-linux -A nixosTests.chromium -A chromedriver
/nix/store/zx7sb2352blwwb1qrcbz6i47m58gm2wk-vm-test-run-chromium-stable
/nix/store/2bsh39bq1iw2z1g9jxj9xn1g0yj03v4k-chromedriver-unwrapped-138.0.7204.49
~~~
