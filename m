From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 138.0.7204.92 -> 138.0.7204.100
Date: Wed, 09 Jul 2025 04:19:51 +0000
Message-ID: <423660.c3051060306@nixpkgs.nixlore.dev>
In-Reply-To: <423660@nixpkgs.nixlore.dev>
References: <423660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423660#issuecomment-3051060306
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423660 --skip-package sitespeed-io`
Commit: `5f733bba5afa0bd4a3a811f25a7fe2642c651ae1`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 23 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build -A nixosTests.chromium
/nix/store/2kb0jf9x4sp2n5696w7ynbld8jf8jllh-vm-test-run-chromium-stable
~~~
