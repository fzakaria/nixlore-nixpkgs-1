From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05 ] {,ungoogled-}chromium: 119.0.6045.123 -> 119.0.6045.159
Date: Sat, 18 Nov 2023 21:13:31 +0000
Message-ID: <268189.c1817643687@nixpkgs.nixlore.dev>
In-Reply-To: <268189@nixpkgs.nixlore.dev>
References: <268189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268189#issuecomment-1817643687
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268189` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
/nix/store/mq2f0ppqbw0figy2q5sqghb7vg5hs8ic-vm-test-run-chromium-ungoogled
/nix/store/yy7icjsqs76mdschp2qcdv2xwhhrbmgl-vm-test-run-chromium-stable
```
