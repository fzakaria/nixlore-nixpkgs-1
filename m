From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] {ungoogled-,}chromium,chromedriver: 119.0.6045.199/105 -> 120.0.6099.71
Date: Sun, 10 Dec 2023 13:55:39 +0000
Message-ID: <273132.c1848972322@nixpkgs.nixlore.dev>
In-Reply-To: <273132@nixpkgs.nixlore.dev>
References: <273132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273132#issuecomment-1848972322
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/4jz2kykr3gfrf4407lnh9slzbhbw2pl6-vm-test-run-chromium-stable
/nix/store/ca237v7gvs7jrkhnw5nccp8nwvxl5k49-vm-test-run-chromium-ungoogled
```
