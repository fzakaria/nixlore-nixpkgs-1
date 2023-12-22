From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium,chromedriver: 120.0.6099.71/109 -> 120.0.6099.109/129
Date: Fri, 22 Dec 2023 13:22:23 +0000
Message-ID: <275940.r1794477092@nixpkgs.nixlore.dev>
In-Reply-To: <275940@nixpkgs.nixlore.dev>
References: <275940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275940#pullrequestreview-1794477092
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 275940` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sharedown
- sitespeed-io

  21 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-10702-gbfbfb344598544058481e254b9f0f174d05b5e6a
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/7w4pqsm2gcc2cjd9yhgvrmsk2dmx9qbr-vm-test-run-chromium-ungoogled
/nix/store/705ff6xdynjzzn8mwr8pizji4b22c58w-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
