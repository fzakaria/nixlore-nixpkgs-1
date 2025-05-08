From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 136.0.7103.59-1 -> 136.0.7103.92-1
Date: Thu, 08 May 2025 13:19:33 +0000
Message-ID: <405089.c2863043906@nixpkgs.nixlore.dev>
In-Reply-To: <405089@nixpkgs.nixlore.dev>
References: <405089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405089#issuecomment-2863043906
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405089`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/5c4dhydhpnc0cmn49h53h8v3izvyakbr-vm-test-run-chromium-ungoogled
~~~
