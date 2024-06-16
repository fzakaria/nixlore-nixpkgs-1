From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] chromedriver,chromium: 126.0.6478.55 -> 126.0.6478.61
Date: Sun, 16 Jun 2024 14:23:23 +0000
Message-ID: <320159.c2171687320@nixpkgs.nixlore.dev>
In-Reply-To: <320159@nixpkgs.nixlore.dev>
References: <320159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320159#issuecomment-2171687320
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320159` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  19 packages built:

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
- vhs
- wayback

~~~shell
# git describe --abbrev=40
23.11-6672-gc884223af91820615a6146af1ae1fea25c107005
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/ingm6igwadw6pc0smq67z65a8nhs265n-vm-test-run-chromium-stable
~~~
