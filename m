From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] {ungoogled-,}chromium: 120.0.6099.71 -> 120.0.6099.109
Date: Fri, 15 Dec 2023 22:06:41 +0000
Message-ID: <274486.c1858545371@nixpkgs.nixlore.dev>
In-Reply-To: <274486@nixpkgs.nixlore.dev>
References: <274486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274486#issuecomment-1858545371
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274486` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built:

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
- sharedown
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
23.05-4780-g9f617c1533ee1222531c66aa4b80295f89cb7bec
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/2nhgzsc9zlq75iarfp6krv15cbw91f1b-vm-test-run-chromium-ungoogled
/nix/store/j7gry5g2wvmnpch4l4n91lh1rlqj9y0z-vm-test-run-chromium-stable
```
