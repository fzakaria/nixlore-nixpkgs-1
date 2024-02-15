From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] {ungoogled-,}chromium: 121.0.6167.160 -> 121.0.6167.184
Date: Thu, 15 Feb 2024 11:46:04 +0000
Message-ID: <288891.r1882571439@nixpkgs.nixlore.dev>
In-Reply-To: <288891@nixpkgs.nixlore.dev>
References: <288891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288891#pullrequestreview-1882571439
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 288891` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- aws-azure-login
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

~~~bash
# git describe --abbrev=40
23.11-3346-g058336b2b3a1cfef76fa84487aca3f4def26cf2d
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/nfnhl7bs75zsy5q43dgcxv3fb4zmsx46-vm-test-run-chromium-ungoogled
/nix/store/2a7g47fbjvgag36q7rssgwnbm8q50b8w-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
