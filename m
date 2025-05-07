From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 136.0.7103.59 -> 136.0.7103.92
Date: Wed, 07 May 2025 15:44:15 +0000
Message-ID: <404792.c2859105155@nixpkgs.nixlore.dev>
In-Reply-To: <404792@nixpkgs.nixlore.dev>
References: <404792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404792#issuecomment-2859105155
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404792`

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
# nix-build nixos/tests/chromium.nix -A stable --system x86_64-linux
/nix/store/2kf1xzif2qjjh9igs8rzd0lsd53bfmzp-vm-test-run-chromium-stable
~~~
