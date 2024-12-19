From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium,chromedriver: 131.0.6778.139 -> 131.0.6778.204, fix cross-"building" of recompressed FODs
Date: Thu, 19 Dec 2024 20:25:04 +0000
Message-ID: <366589.c2555710822@nixpkgs.nixlore.dev>
In-Reply-To: <366589@nixpkgs.nixlore.dev>
References: <366589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366589#issuecomment-2555710822
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366589`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- froide
- froide.dist
- python311Packages.froide
- python311Packages.froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 40 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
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
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.great-tables
- python311Packages.great-tables.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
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
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/gq835jzl5abnxcwvjnk8hywycmf1akn2-vm-test-run-chromium-stable
~~~
