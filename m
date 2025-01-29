From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 132.0.6834.110 -> 132.0.6834.159
Date: Wed, 29 Jan 2025 20:00:04 +0000
Message-ID: <377635.c2622716561@nixpkgs.nixlore.dev>
In-Reply-To: <377635@nixpkgs.nixlore.dev>
References: <377635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377635#issuecomment-2622716561
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377635`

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

  :white_check_mark: 38 packages built:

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
- sitespeed-io
- vhs
- wayback

No new breakages, works on `x86_64-linux` under Wayland/Sway and the X11-based VM tests passes.
