From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromium: fix rust toolchain and remove M121 workaround, {ungoogled-,}chromium: 121.0.6167.85 -> 121.0.6167.139
Date: Fri, 02 Feb 2024 23:51:25 +0000
Message-ID: <285839.r1860637642@nixpkgs.nixlore.dev>
In-Reply-To: <285839@nixpkgs.nixlore.dev>
References: <285839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285839#pullrequestreview-1860637642
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 285839` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
23.11-2993-g8291ae11693887805b163e19da8bdf48c46ebd0b
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/kr6axnpnypk6vsngx7lhnpnsxjm2h9kx-vm-test-run-chromium-ungoogled
/nix/store/zrkav2202rikiyhcw1bvrb0grd2wrgwb-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
