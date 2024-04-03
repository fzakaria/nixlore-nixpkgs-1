From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium: 123.0.6312.86 -> 123.0.6312.105
Date: Wed, 03 Apr 2024 22:37:27 +0000
Message-ID: <301277.c2035725312@nixpkgs.nixlore.dev>
In-Reply-To: <301277@nixpkgs.nixlore.dev>
References: <301277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301277#issuecomment-2035725312
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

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
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-55474-g67e2bc037137e4fdcf6b3132a4f54c165726500b
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/1dfglpqy8gpq1654ci8d97rxfaiy9551-vm-test-run-chromium-stable
~~~
