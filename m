From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 131.0.6778.204 -> 131.0.6778.264
Date: Thu, 09 Jan 2025 00:08:33 +0000
Message-ID: <372159.c2578922500@nixpkgs.nixlore.dev>
In-Reply-To: <372159@nixpkgs.nixlore.dev>
References: <372159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372159#issuecomment-2578922500
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372159`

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
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/k11mjpvxa658wzil7riwzfj9rqcn4qcj-vm-test-run-chromium-stable
~~~
