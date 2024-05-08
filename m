From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] chromium: 124.0.6367.118 -> 124.0.6367.155, chromedriver: 124.0.6367.91 -> 124.0.6367.155
Date: Wed, 08 May 2024 22:54:49 +0000
Message-ID: <310133.c2101630245@nixpkgs.nixlore.dev>
In-Reply-To: <310133@nixpkgs.nixlore.dev>
References: <310133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310133#issuecomment-2101630245
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310133` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

---

~~~
# git describe --abbrev=40
23.11-6072-gfe14917e03c0d452c524a1e18b74c516b80a81d4
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/f9hf7anc8dvb3wsnnj6964vm83hlbyiv-vm-test-run-chromium-stable
~~~
