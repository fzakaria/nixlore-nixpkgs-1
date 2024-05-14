From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromedriver,{,ungoogled-}chromium: 124.0.6367.201 -> 124.0.6367.207
Date: Tue, 14 May 2024 12:45:59 +0000
Message-ID: <311510.r2055258528@nixpkgs.nixlore.dev>
In-Reply-To: <311510@nixpkgs.nixlore.dev>
References: <311510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311510#pullrequestreview-2055258528
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 311510` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
24.05-pre-74751-gb3bbba605ac5b1f525bbb145d3ede8514012e191
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/j29in7j0p4vp06wgqgq6mrq0i4zxvbwc-vm-test-run-chromium-stable
/nix/store/kjay2sslw0gv1vjnwza737wlh5xgcs89-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
