From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fetch src from git instead of using release tarball, {ungoogled-,}chromium,chromedriver: 130.0.6723.116 -> 131.0.6778.69/85
Date: Wed, 20 Nov 2024 13:45:49 +0000
Message-ID: <357371.c2488628513@nixpkgs.nixlore.dev>
In-Reply-To: <357371@nixpkgs.nixlore.dev>
References: <357371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357371#issuecomment-2488628513
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357371`

---
### `x86_64-linux`

  :white_check_mark: 42 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback
```bash
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/f72drll5q6msblm2hc8vdhr34s8f8bm3-vm-test-run-chromium-stable
/nix/store/ri0lf2yhzxga627s3lwcsdgix5vwf4py-vm-test-run-chromium-ungoogled
```
