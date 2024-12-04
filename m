From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] chromium,chromedriver: 131.0.6778.85 -> 131.0.6778.108
Date: Wed, 04 Dec 2024 19:15:22 +0000
Message-ID: <361720.c2518350874@nixpkgs.nixlore.dev>
In-Reply-To: <361720@nixpkgs.nixlore.dev>
References: <361720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361720#issuecomment-2518350874
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361720`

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
```
# nix-build -A stable nixos/tests/chromium.nix 
/nix/store/p2z010xmy0anbk0n9c8mixvqg2xbzha4-vm-test-run-chromium-stable
```
