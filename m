From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromedriver,{,ungoogled-}chromium: 124.0.6367.155 -> 124.0.6367.201
Date: Fri, 10 May 2024 15:36:23 +0000
Message-ID: <310471.r2050335648@nixpkgs.nixlore.dev>
In-Reply-To: <310471@nixpkgs.nixlore.dev>
References: <310471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310471#pullrequestreview-2050335648
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 310471` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

~~~shell
# git describe --abbrev=40
24.05-pre-72475-g958bde70240993897ead9c9bc068e9dbde4bac55
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/kqdp5fxpfcamij2kyanqpd5wr0rkjw5n-vm-test-run-chromium-stable
/nix/store/0x6cl44iwb2zxw0hibmpzkdna41cnznl-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
