From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] {ungoogled-,}chromium: 118.0.5993.88 -> 118.0.5993.117
Date: Sun, 29 Oct 2023 01:53:07 +0000
Message-ID: <264017.c1783974980@nixpkgs.nixlore.dev>
In-Reply-To: <264017@nixpkgs.nixlore.dev>
References: <264017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264017#issuecomment-1783974980
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264017` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/19q8xc5ywrncrp5wmayp3kiy2y003c46-vm-test-run-chromium-ungoogled
/nix/store/i13yxwmlqcs66fdblgy0m0wmjg49ja2y-vm-test-run-chromium-stable
```
