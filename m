From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 136.0.7103.113 -> 137.0.7151.55
Date: Wed, 28 May 2025 02:27:42 +0000
Message-ID: <411600.c2914698595@nixpkgs.nixlore.dev>
In-Reply-To: <411600@nixpkgs.nixlore.dev>
References: <411600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411600#issuecomment-2914698595
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411600`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 24 packages built:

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
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/malcsqzdrs4rrkq0ryfhmpwnd5nrrgs2-vm-test-run-chromium-stable

# nix-build -A nixosTests.chromium --system aarch64-linux
/nix/store/cgb83vgnvh674niw6xis6m4mfwkdcfnn-vm-test-run-chromium-stable
~~~
