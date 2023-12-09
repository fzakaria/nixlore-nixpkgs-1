From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] {ungoogled-,}chromium,chromedriver: 119.0.6045.199/105 -> 120.0.6099.71
Date: Sat, 09 Dec 2023 22:32:12 +0000
Message-ID: <273116.c1848767662@nixpkgs.nixlore.dev>
In-Reply-To: <273116@nixpkgs.nixlore.dev>
References: <273116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273116#issuecomment-1848767662
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273116` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
/nix/store/kzv1vzi0ymqly2mgprgh14f9f729pnkq-vm-test-run-chromium-ungoogled
/nix/store/wamnmkp4g05aic9z5zzd9swg9y48hqg8-vm-test-run-chromium-stable
```
