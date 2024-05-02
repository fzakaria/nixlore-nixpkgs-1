From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] chromium: 124.0.6367.91 -> 124.0.6367.118, lower version range of `--ozone-platform-hint` patch
Date: Thu, 02 May 2024 13:48:32 +0000
Message-ID: <308401.c2090548631@nixpkgs.nixlore.dev>
In-Reply-To: <308401@nixpkgs.nixlore.dev>
References: <308401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308401#issuecomment-2090548631
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308401` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  18 packages built:

- aws-azure-login
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-cli
- mermaid-filter
- netflix
- percollate
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sitespeed-io
- vhs
- wayback

---
```shell
# git describe --abbrev=40
23.11-5812-g4ffaf69f5f50da972eec1a288b38e3a7a08bb0a5
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/vs363ww90scxpfr9qmkjpdhac18dpr8n-vm-test-run-chromium-stable
```
