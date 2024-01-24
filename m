From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromium: 120.0.6099.224 -> 121.0.6167.85, google-chrome: unbreak build in M121
Date: Wed, 24 Jan 2024 22:51:27 +0000
Message-ID: <283558.r1842532553@nixpkgs.nixlore.dev>
In-Reply-To: <283558@nixpkgs.nixlore.dev>
References: <283558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283558#pullrequestreview-1842532553
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 283558` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- aws-azure-login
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
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.11-2546-g6737bac6ac4a5314f34d2c736360a23182c09f17
# nix-build -A stable nixos/tests/chromium.nix 
/nix/store/bi15fzh12n2gd47cgd86gvk89ys9rl0z-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
