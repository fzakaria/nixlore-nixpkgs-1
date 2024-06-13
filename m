From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] chromedriver,chromium: 125.0.6422.141 -> 126.0.6478.55, rebase patches, extend tarball exclude
Date: Thu, 13 Jun 2024 10:01:00 +0000
Message-ID: <319399.c2165189314@nixpkgs.nixlore.dev>
In-Reply-To: <319399@nixpkgs.nixlore.dev>
References: <319399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319399#issuecomment-2165189314
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319399` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
23.11-6652-g5c2ec3a5c2ee9909904f860dadc19bc12cd9cc44
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/i72vjy5sl81lhhqnd76mklp56w3s17g2-vm-test-run-chromium-stable
~~~
