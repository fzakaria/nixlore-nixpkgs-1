From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver,{,ungoogled-}chromium: 127.0.6533.99 -> 127.0.6533.119
Date: Thu, 15 Aug 2024 01:00:31 +0000
Message-ID: <334721.c2290190825@nixpkgs.nixlore.dev>
In-Reply-To: <334721@nixpkgs.nixlore.dev>
References: <334721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334721#issuecomment-2290190825
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334721 --skip-package ungoogled-chromium` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- flaresolverr
- gotenberg
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

~~~
 # git describe --abbrev=40
24.11-pre-36912-g6e8fd7e6ceeee6201d30a200fc83de299afe6eb4
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/wz5m4hlaza8wrqpl5396fw0nv3kyzyal-vm-test-run-chromium-stable
~~~
