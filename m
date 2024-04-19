From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromium: 123.0.6312.122 -> 124.0.6367.60, fix M124+ build by using the vendored libwebp
Date: Fri, 19 Apr 2024 15:15:04 +0000
Message-ID: <305145.c2066786980@nixpkgs.nixlore.dev>
In-Reply-To: <305145@nixpkgs.nixlore.dev>
References: <305145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305145#issuecomment-2066786980
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305145` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  18 packages built:

- aws-azure-login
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
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sitespeed-io
- vhs
- wayback

~~~bash
# git describe --abbrev=40
23.11-5495-g53db7691fa9f6a2ca1887769919e4b8495cb7709

# nix-build -A stable nixos/tests/chromium.nix
/nix/store/mfw0hrk85hc9q1cz45rnsj85h98cna8g-vm-test-run-chromium-stable
~~~
