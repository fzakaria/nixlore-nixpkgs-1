From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 134.0.6998.117 -> 134.0.6998.165
Date: Sat, 22 Mar 2025 11:09:05 +0000
Message-ID: <391997.c2745214566@nixpkgs.nixlore.dev>
In-Reply-To: <391997@nixpkgs.nixlore.dev>
References: <391997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391997#issuecomment-2745214566
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391997`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- flaresolverr
- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 1 package failed to build:

- sitespeed-io

  :white_check_mark: 40 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- google-lighthouse
- gotenberg
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- pinnwand
- pinnwand.dist
- playwright-test
- puppeteer-cli
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/fgcnsv843sslk58ing76p1cxs2x0zjp8-vm-test-run-chromium-stable
~~~
