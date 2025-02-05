From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 132.0.6834.159 -> 133.0.6943.53
Date: Wed, 05 Feb 2025 22:07:01 +0000
Message-ID: <379641.c2638145656@nixpkgs.nixlore.dev>
In-Reply-To: <379641@nixpkgs.nixlore.dev>
References: <379641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379641#issuecomment-2638145656
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379641 --skip-package sitespeed-io`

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

  :x: 3 packages failed to build:

- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- undetected-chromedriver

  :white_check_mark: 37 packages built:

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
- vhs
- wayback

Excluded `sitespeed-io` because I did not feel like compiling Firefox right now. Besides that, no new breakages.
