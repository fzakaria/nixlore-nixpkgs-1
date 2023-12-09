From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium,chromedriver: 119.0.6045.199/105 -> 120.0.6099.71
Date: Sat, 09 Dec 2023 11:30:05 +0000
Message-ID: <272487.c1848380941@nixpkgs.nixlore.dev>
In-Reply-To: <272487@nixpkgs.nixlore.dev>
References: <272487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272487#issuecomment-1848380941
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272487` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/755rn0pjr9vqm4g3g2x1jxgdisfy0x1l-vm-test-run-chromium-ungoogled
/nix/store/f9i1x8qkabdl6ffhvc4r9iigpfiywch4-vm-test-run-chromium-stable
```
