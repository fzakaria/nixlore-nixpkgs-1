From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 134.0.6998.35 -> 134.0.6998.88
Date: Tue, 11 Mar 2025 01:12:16 +0000
Message-ID: <388816.c2712202267@nixpkgs.nixlore.dev>
In-Reply-To: <388816@nixpkgs.nixlore.dev>
References: <388816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388816#issuecomment-2712202267
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388816`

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
/nix/store/dscfxjl029aln8vf1pq2z41vk96w8qnn-vm-test-run-chromium-stable
~~~
