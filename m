From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 131.0.6778.264 -> 132.0.6834.83
Date: Wed, 15 Jan 2025 16:37:31 +0000
Message-ID: <374093.c2593408575@nixpkgs.nixlore.dev>
In-Reply-To: <374093@nixpkgs.nixlore.dev>
References: <374093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374093#issuecomment-2593408575
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374093`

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

  :x: 4 packages failed to build:

- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist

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

cc @onny, `django-filingcabinet`'s `checkPhase`fails with:

> [err] Old Headless mode has been removed from the Chrome binary. Please use the new Headless mode (https://developer.chrome.com/docs/chromium/new-headless) or the chrome-headless-shell which is a standalone implementation of the old Headless mode (https://developer.chrome.com/blog/chrome-headless-shell).
