From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] {,ungoogled-}chromium: 119.0.6045.159 -> 119.0.6045.199
Date: Fri, 01 Dec 2023 14:20:50 +0000
Message-ID: <271292.c1836197284@nixpkgs.nixlore.dev>
In-Reply-To: <271292@nixpkgs.nixlore.dev>
References: <271292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271292#issuecomment-1836197284
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271292` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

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
- sharedown
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/fddv8kqn3xvy9mpzlxc2zvb56i1hmqpw-vm-test-run-chromium-ungoogled
/nix/store/pjw408x6hjpia5xcwx5gbpnqlnf8p30s-vm-test-run-chromium-stable
```
