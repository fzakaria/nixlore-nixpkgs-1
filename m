From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromedriver: 125.0.6422.78 -> 125.0.6422.141, {ungoogled-,}chromium: 125.0.6422.112 -> 125.0.6422.141
Date: Sat, 01 Jun 2024 14:05:55 +0000
Message-ID: <316312.c2143460839@nixpkgs.nixlore.dev>
In-Reply-To: <316312@nixpkgs.nixlore.dev>
References: <316312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316312#issuecomment-2143460839
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 316312` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  21 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

~~~shell
# git describe --abbrev=40
23.11-6524-ga91b8712e62deae626dc7c2cbe1d0eb6be7ce106
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/dypqa4p62cs687l064bdplw46hnjamba-vm-test-run-chromium-stable
/nix/store/9qwfzzxb0dnc2slq1im621mknadh8iyd-vm-test-run-chromium-ungoogled
~~~
