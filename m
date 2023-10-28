From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium: 118.0.5993.88 -> 118.0.5993.117
Date: Sat, 28 Oct 2023 17:24:56 +0000
Message-ID: <263825.c1783876246@nixpkgs.nixlore.dev>
In-Reply-To: <263825@nixpkgs.nixlore.dev>
References: <263825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263825#issuecomment-1783876246
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263825` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  19 packages built:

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
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/5han8la8m213qwyp3g8i3vx2y3vs2sfk-vm-test-run-chromium-ungoogled
/nix/store/k26ip9ll03pil5c488a39xsna1r4018b-vm-test-run-chromium-stable
```
