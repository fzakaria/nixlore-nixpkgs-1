From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] chromedriver,chromium: 125.0.6422.60 -> 125.0.6422.76
Date: Wed, 22 May 2024 20:06:32 +0000
Message-ID: <313677.c2125656748@nixpkgs.nixlore.dev>
In-Reply-To: <313677@nixpkgs.nixlore.dev>
References: <313677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313677#issuecomment-2125656748
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313677` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  19 packages built:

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
- vhs
- wayback

~~~shell
# git describe --abbrev=40
23.11-6282-g0b983a3fb219d173346a6f4de0cd4afe7aad3ad4
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/lig2piiah347x7wxarqgrhiw286ymqlw-vm-test-run-chromium-stable
~~~
