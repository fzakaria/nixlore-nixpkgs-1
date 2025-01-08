From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 131.0.6778.204 -> 131.0.6778.264
Date: Wed, 08 Jan 2025 14:51:35 +0000
Message-ID: <371907.c2577863954@nixpkgs.nixlore.dev>
In-Reply-To: <371907@nixpkgs.nixlore.dev>
References: <371907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371907#issuecomment-2577863954
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371907`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 2 packages failed to build:

- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist

  :white_check_mark: 40 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- flaresolverr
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
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/rghfiy4wdzx5jp2ac7hl4d1cy4bpzvgf-vm-test-run-chromium-stable
~~~
