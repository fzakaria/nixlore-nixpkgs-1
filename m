From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] chromedriver,chromium: 125.0.6422.141 -> 126.0.6478.55, rebase patches, extend tarball exclude
Date: Thu, 13 Jun 2024 09:30:14 +0000
Message-ID: <319392.c2165121795@nixpkgs.nixlore.dev>
In-Reply-To: <319392@nixpkgs.nixlore.dev>
References: <319392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319392#issuecomment-2165121795
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319392` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

~~~shell
# git describe --abbrev=40
24.05-pre-80216-g972508235794382cdd01db597094a20b38364e8d
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/z1ya623scakksb3j4brsjvp204h4fiv3-vm-test-run-chromium-stable
~~~
