From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] chromium: 131.0.6778.108 -> 131.0.6778.139
Date: Thu, 12 Dec 2024 15:35:29 +0000
Message-ID: <364233.c2539304602@nixpkgs.nixlore.dev>
In-Reply-To: <364233@nixpkgs.nixlore.dev>
References: <364233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364233#issuecomment-2539304602
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364233`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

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

~~~bash
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/q4kzri15wczjbaxfqah17g7752prgppr-vm-test-run-chromium-stable
~~~

And again, eval failure reported by ofborg is unrelated to this PR. See https://github.com/NixOS/nixpkgs/pull/364060#issuecomment-2537278043
