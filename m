From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] chromedriver,chromium: 126.0.6478.55 -> 126.0.6478.61
Date: Sun, 16 Jun 2024 14:23:21 +0000
Message-ID: <320160.c2171687307@nixpkgs.nixlore.dev>
In-Reply-To: <320160@nixpkgs.nixlore.dev>
References: <320160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320160#issuecomment-2171687307
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320160` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
24.05-pre-80335-g775cdd42ab8acf9a9da38e71888a1ed8528f1ee5
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/4f6c1kmsavm0340qkab07yzgiv131chy-vm-test-run-chromium-stable
~~~
