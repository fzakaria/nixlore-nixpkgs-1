From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] {,ungoogled-}chromium: 119.0.6045.159 -> 119.0.6045.199
Date: Fri, 01 Dec 2023 19:27:23 +0000
Message-ID: <271317.c1836655738@nixpkgs.nixlore.dev>
In-Reply-To: <271317@nixpkgs.nixlore.dev>
References: <271317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271317#issuecomment-1836655738
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271317` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
/nix/store/s7iaaxm3bgbabsymsp5qbvf9q7v2bxcf-vm-test-run-chromium-ungoogled
/nix/store/5jjhdzx8wz4n2mbh02nraf68p44yckha-vm-test-run-chromium-stable
```
