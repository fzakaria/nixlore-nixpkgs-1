From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix rust toolchain and remove M121 workaround, {ungoogled-,}chromium: 121.0.6167.85 -> 121.0.6167.139
Date: Fri, 02 Feb 2024 16:24:29 +0000
Message-ID: <285327.c1924206750@nixpkgs.nixlore.dev>
In-Reply-To: <285327@nixpkgs.nixlore.dev>
References: <285327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285327#issuecomment-1924206750
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285327` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  2 packages failed to build:

- sharedown
- sitespeed-io

  17 packages built:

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
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-27391-g69633e5dd8262aa5f7e6a251117dc848ef5631e7
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/bppjfjgxd0nd07m685061ira97zgkk7z-vm-test-run-chromium-ungoogled
/nix/store/z8fp1hl36ljz5przi4wsnq9k6b73m38s-vm-test-run-chromium-stable
~~~
