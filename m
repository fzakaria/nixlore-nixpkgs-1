From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver,chromium: 126.0.6478.55 -> 126.0.6478.61
Date: Sun, 16 Jun 2024 00:06:02 +0000
Message-ID: <320097.c2170981107@nixpkgs.nixlore.dev>
In-Reply-To: <320097@nixpkgs.nixlore.dev>
References: <320097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320097#issuecomment-2170981107
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320097` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

~~~
# git describe --abbrev=40
24.05-pre-88367-g2c30d2435faa4d27febb1de1b263fd0058a3a728
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/y3anigjfmm3qfip73h15xlx0dgxpmcyv-vm-test-run-chromium-stable
~~~

Seems to work fine.
