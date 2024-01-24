From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 120.0.6099.224 -> 121.0.6167.85, google-chrome: unbreak build in M121
Date: Wed, 24 Jan 2024 16:03:14 +0000
Message-ID: <283371.c1908433756@nixpkgs.nixlore.dev>
In-Reply-To: <283371@nixpkgs.nixlore.dev>
References: <283371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283371#issuecomment-1908433756
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283371` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review) **(without the `google-chrome` fixup)**

  2 packages marked as broken and skipped:

- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  4 packages failed to build:

- google-chrome
- netflix
- sharedown
- sitespeed-io

  16 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-23970-g95c1439b205d507f3cb88aae76e02cd6a01ac504
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/ydpmzp3ar3ga7k89gw1wnawsmhf6x2vb-vm-test-run-chromium-stable
```
