From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver,chromium: 123.0.6312.58 -> 123.0.6312.86
Date: Wed, 27 Mar 2024 02:53:48 +0000
Message-ID: <299319.c2021823826@nixpkgs.nixlore.dev>
In-Reply-To: <299319@nixpkgs.nixlore.dev>
References: <299319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299319#issuecomment-2021823826
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299319` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-cli
- mermaid-filter
- netflix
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
- sitespeed-io
- vhs
- wayback

~~~bash
# git describe --abbrev=40
24.05-pre-52139-gc77e28a0137b288ed46550d8940301b2f79903c0
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/57vw4a0s41wh3vwaga327s8kq5xakymw-vm-test-run-chromium-stable
~~~
