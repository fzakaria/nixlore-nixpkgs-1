From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] chromium: 120.0.6099.199 -> 120.0.6099.216
Date: Wed, 10 Jan 2024 11:02:54 +0000
Message-ID: <279980.c1884632674@nixpkgs.nixlore.dev>
In-Reply-To: <279980@nixpkgs.nixlore.dev>
References: <279980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279980#issuecomment-1884632674
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- sharedown
- sitespeed-io
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.11-1816-g41cc007ec08faecf4156bf73271b218249984088

# nix-build -A stable nixos/tests/chromium.nix 
/nix/store/m8wkc2p8n8daaj41iwzp1n7pnf38zswr-vm-test-run-chromium-stable
```
