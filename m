From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 121.0.6167.139 -> 121.0.6167.160
Date: Wed, 07 Feb 2024 22:32:10 +0000
Message-ID: <287005.c1933045806@nixpkgs.nixlore.dev>
In-Reply-To: <287005@nixpkgs.nixlore.dev>
References: <287005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287005#issuecomment-1933045806
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287005` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  2 packages failed to build:

- sharedown
- sitespeed-io

  15 packages built:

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
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-30044-gbf576e6b59b9b5d46bf0e32d37cd437a093915c5 
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/vrmvi228ij5g7jkpddcrrv77kh1m08n2-vm-test-run-chromium-stable
```
