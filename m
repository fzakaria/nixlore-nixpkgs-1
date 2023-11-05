From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] {,ungoogled-}chromium,chromedriver: 118.0.5993.117/70 -> 119.0.6045.105
Date: Sun, 05 Nov 2023 13:30:47 +0000
Message-ID: <265527.c1793738477@nixpkgs.nixlore.dev>
In-Reply-To: <265527@nixpkgs.nixlore.dev>
References: <265527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265527#issuecomment-1793738477
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265527` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/absg21as8y3903pb5spzcxgi724rac05-vm-test-run-chromium-ungoogled
/nix/store/qmls3kk4v828d8pl56zj17rs70swwhia-vm-test-run-chromium-stable
```
