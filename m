From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] {ungoogled-,}chromium,chromedriver: 120.0.6099.71/109 -> 120.0.6099.109/129
Date: Fri, 22 Dec 2023 21:58:47 +0000
Message-ID: <276051.c1868094793@nixpkgs.nixlore.dev>
In-Reply-To: <276051@nixpkgs.nixlore.dev>
References: <276051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276051#issuecomment-1868094793
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276051` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- chromedriver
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
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.11-1223-g6a5f9af225d183c4b744bb40a57e1c56f285c801
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/l5b2mc0ffhvfml05iw0i0mlm4gsfp0wn-vm-test-run-chromium-ungoogled
/nix/store/0ld8kfx5w23vfwd4bqjkp13xybk239vb-vm-test-run-chromium-stable
```
