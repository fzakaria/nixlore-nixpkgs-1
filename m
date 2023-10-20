From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] {ungoogled-,}chromium: 118.0.5993.70 -> 118.0.5993.88, fix update.py
Date: Fri, 20 Oct 2023 20:53:38 +0000
Message-ID: <262316.c1773380314@nixpkgs.nixlore.dev>
In-Reply-To: <262316@nixpkgs.nixlore.dev>
References: <262316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262316#issuecomment-1773380314
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262316` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
nix-build -A stable -A ungoogled nixos/tests/chromium.nix 
/nix/store/f01v8vz7s63wqgpbzdclhrzwp61jja6v-vm-test-run-chromium-stable
/nix/store/fd2141zxfa6mb40qkjcr3py23klgm8xv-vm-test-run-chromium-ungoogled
```
