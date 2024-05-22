From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver,chromium: 125.0.6422.60 -> 125.0.6422.76
Date: Wed, 22 May 2024 13:25:27 +0000
Message-ID: <313527.c2124794780@nixpkgs.nixlore.dev>
In-Reply-To: <313527@nixpkgs.nixlore.dev>
References: <313527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313527#issuecomment-2124794780
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
24.05-pre-78464-g3260b8cc1020677048008323c2564d434449e9c2
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/q8xd5gnh6i7hc9fjvjn2fval4qq7qpaj-vm-test-run-chromium-stable
~~~
