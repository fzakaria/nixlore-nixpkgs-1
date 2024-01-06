From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] {ungoogled-,}chromium: 120.0.6099.129 -> 120.0.6099.199, improve and move `recompressTarball`
Date: Sat, 06 Jan 2024 01:30:40 +0000
Message-ID: <278971.c1879483524@nixpkgs.nixlore.dev>
In-Reply-To: <278971@nixpkgs.nixlore.dev>
References: <278971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278971#issuecomment-1879483524
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278971` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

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
- sharedown
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.11-1650-gb4ccf4688c5c77424783c4b8ab24b14b9fd6b4fc
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/avixpp756hzmn6d12y6q3q24asmdmakd-vm-test-run-chromium-ungoogled
/nix/store/z184m9wn74vlfayl7bmq83r7mz6z24p4-vm-test-run-chromium-stable
```
