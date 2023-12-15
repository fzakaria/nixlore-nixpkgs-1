From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] {ungoogled-,}chromium: 120.0.6099.71 -> 120.0.6099.109
Date: Fri, 15 Dec 2023 15:24:19 +0000
Message-ID: <274360.c1858056458@nixpkgs.nixlore.dev>
In-Reply-To: <274360@nixpkgs.nixlore.dev>
References: <274360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274360#issuecomment-1858056458
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
23.11-953-gdff64d4ba6e9dc3f0a4ef8737f372a528d5bc8d1
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/0ph62ikm0ganb6jfv5f10wrkh54m55nw-vm-test-run-chromium-ungoogled
/nix/store/aiqhab7mwlsicxnb4i4nxkna65cwccvv-vm-test-run-chromium-stable
```
