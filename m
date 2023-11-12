From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] {,ungoogled-}chromium: 119.0.6045.105 -> 119.0.6045.123
Date: Sun, 12 Nov 2023 13:45:45 +0000
Message-ID: <266951.c1807133524@nixpkgs.nixlore.dev>
In-Reply-To: <266951@nixpkgs.nixlore.dev>
References: <266951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266951#issuecomment-1807133524
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266951` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
/nix/store/1igcx5b30nxwl74lvhy22wbvv4il8x1h-vm-test-run-chromium-ungoogled
/nix/store/08yysj8rz3f3w1c561ni1rjbndiw3bv3-vm-test-run-chromium-stable
```
