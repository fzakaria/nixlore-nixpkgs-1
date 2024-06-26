From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] chromedriver: 126.0.6478.61 -> 126.0.6478.126, chromium: 126.0.6478.61 -> 126.0.6478.126
Date: Wed, 26 Jun 2024 00:13:30 +0000
Message-ID: <321137.c2190241884@nixpkgs.nixlore.dev>
In-Reply-To: <321137@nixpkgs.nixlore.dev>
References: <321137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321137#issuecomment-2190241884
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 321137` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
23.11-6759-g044299a26505c304cfbbd489080c0f2176de2ccb
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/z8y0hwdanc1vpxvzaz7is8pbyg3zl7l9-vm-test-run-chromium-stable
~~~
