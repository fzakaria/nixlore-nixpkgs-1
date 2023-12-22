From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] {ungoogled-,}chromium,chromedriver: 120.0.6099.71/109 -> 120.0.6099.109/129
Date: Fri, 22 Dec 2023 21:58:49 +0000
Message-ID: <276053.c1868094807@nixpkgs.nixlore.dev>
In-Reply-To: <276053@nixpkgs.nixlore.dev>
References: <276053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276053#issuecomment-1868094807
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276053` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- netflix
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- reveal-md
- selendroid
- selenium-server-standalone
- sharedown
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.05-4851-gd554402150285ec5567922e60d78c3c5e5c964aa
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/skwylcxh3mnj7vpb3d15407b4wwqdn5k-vm-test-run-chromium-ungoogled
/nix/store/l7fr7h6r491423wghr767sfa1jycja1y-vm-test-run-chromium-stable
```
