From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] chromium: 120.0.6099.216 -> 120.0.6099.224
Date: Thu, 18 Jan 2024 21:42:22 +0000
Message-ID: <281667.r1830603481@nixpkgs.nixlore.dev>
In-Reply-To: <281667@nixpkgs.nixlore.dev>
References: <281667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281667#pullrequestreview-1830603481
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 281667` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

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
- sharedown
- sitespeed-io
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.11-2079-gb0092228a011d1fa5c667dd98d02e7afb0ef3626
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/siik5n0sxplvj5c3qvx61yf2ws7irvvr-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
