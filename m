From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium: 120.0.6099.129 -> 120.0.6099.199, improve and move `recompressTarball`
Date: Thu, 04 Jan 2024 17:48:21 +0000
Message-ID: <278603.c1877518918@nixpkgs.nixlore.dev>
In-Reply-To: <278603@nixpkgs.nixlore.dev>
References: <278603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278603#issuecomment-1877518918
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278603` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sharedown
- sitespeed-io

  18 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-14978-g51d4de8c5b7f89f767d6f443115ce0edd55056d0
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/icv64anmrjz0ma2fxhd2gvwymw5z3zfd-vm-test-run-chromium-ungoogled
/nix/store/lx2rwm6ygsw8lng83cq9pssmk972d2q0-vm-test-run-chromium-stable
```
