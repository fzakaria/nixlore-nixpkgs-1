From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver,{ungoogled-,}chromium: 124.0.6367.207 -> 125.0.6422.60
Date: Fri, 17 May 2024 00:47:20 +0000
Message-ID: <312059.c2116435923@nixpkgs.nixlore.dev>
In-Reply-To: <312059@nixpkgs.nixlore.dev>
References: <312059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312059#issuecomment-2116435923
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312059 --skip-package-regex 'ungoogled*'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
```shell
# git describe --abbrev=40
24.05-pre-76216-gea77cefecb0ab07e61d6bde3e24c7ae6820b96d5
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/rxh9003lxsxr6yqk7wi260k8lvsbhzyb-vm-test-run-chromium-stable
```
Will merge shortly after ofborg eval has finished.
