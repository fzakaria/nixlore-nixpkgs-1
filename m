From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromedriver,{,ungoogled-}chromium: 124.0.6367.201 -> 124.0.6367.207
Date: Tue, 14 May 2024 20:48:42 +0000
Message-ID: <311645.c2111115055@nixpkgs.nixlore.dev>
In-Reply-To: <311645@nixpkgs.nixlore.dev>
References: <311645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311645#issuecomment-2111115055
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311645` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  21 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

~~~shell
# git describe --abbrev=40
23.11-6165-g9ddcaffecdf098822d944d4147dd8da30b4e6843
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/plmp0ghp9zhg1qsnwyhfc4s72izjpvxf-vm-test-run-chromium-stable
/nix/store/1i1c24imgs431r8vnfa0fkxylv1djwzs-vm-test-run-chromium-ungoogled
~~~
