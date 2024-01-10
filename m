From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 120.0.6099.199 -> 120.0.6099.216
Date: Wed, 10 Jan 2024 06:51:21 +0000
Message-ID: <279941.c1884285163@nixpkgs.nixlore.dev>
In-Reply-To: <279941@nixpkgs.nixlore.dev>
References: <279941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279941#issuecomment-1884285163
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279941` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sharedown
- sitespeed-io

  16 packages built:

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
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-16957-g2c2cd28d8f3f4e12b38b54507feee565c9f41e2c

# nix-build -A stable nixos/tests/chromium.nix
/nix/store/879yd1620fz7gf0zdb5gkj8krlr6d422-vm-test-run-chromium-stable
```
