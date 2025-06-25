From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 137.0.7151.119 -> 138.0.7204.49
Date: Wed, 25 Jun 2025 11:58:52 +0000
Message-ID: <419801.c3004509276@nixpkgs.nixlore.dev>
In-Reply-To: <419801@nixpkgs.nixlore.dev>
References: <419801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419801#issuecomment-3004509276
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419801 --skip-package sitespeed-io`
Commit: `562ffd30977c6958130112a71b1ee5c906f57adb`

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
# nix-build --system x86_64-linux -A nixosTests.chromium
/nix/store/v35fkc1d2564czingmhjjjpbyi5zgcnn-vm-test-run-chromium-stable

# nix-build --system aarch64-linux -A nixosTests.chromium -A chromedriver
/nix/store/581yjl4cxpm9ig02p8nazahw3lsz2xrk-vm-test-run-chromium-stable
/nix/store/pm75382hryg30zjwcy9li9d4nypslvah-chromedriver-unwrapped-138.0.7204.49
~~~
