From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 137.0.7151.55 -> 137.0.7151.68
Date: Tue, 03 Jun 2025 20:31:10 +0000
Message-ID: <413465.c2937099317@nixpkgs.nixlore.dev>
In-Reply-To: <413465@nixpkgs.nixlore.dev>
References: <413465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413465#issuecomment-2937099317
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413465`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 36 packages built:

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
- vhs
- wayback

~~~bash
# nix-build -A nixosTests.chromium
/nix/store/zw1z89i2hh29papg1yq17jln1b330vx2-vm-test-run-chromium-stable
~~~
