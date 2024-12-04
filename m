From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 131.0.6778.85 -> 131.0.6778.108
Date: Wed, 04 Dec 2024 20:29:02 +0000
Message-ID: <361721.c2518496261@nixpkgs.nixlore.dev>
In-Reply-To: <361721@nixpkgs.nixlore.dev>
References: <361721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361721#issuecomment-2518496261
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361721`

---
### `x86_64-linux`

  :white_check_mark: 35 packages built:

- aws-azure-login
- chromedriver
- chromium.sandbox
- chromium
- fast-cli
- flaresolverr
- gotenberg
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- pinnwand.dist
- pinnwand
- playwright-test
- puppeteer-cli
- python311Packages.great-tables.dist
- python311Packages.great-tables
- python311Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.shiny.dist
- python311Packages.shiny
- python312Packages.great-tables.dist
- python312Packages.great-tables
- python312Packages.pytest-playwright.dist
- python312Packages.pytest-playwright
- python312Packages.shiny.dist
- python312Packages.shiny
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback
```bash
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/9l62cd6pjg63ckfzgd8bfynmnmw08125-vm-test-run-chromium-stable
```
