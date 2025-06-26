From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 137.0.7151.119-1 -> 138.0.7204.49-1
Date: Thu, 26 Jun 2025 21:10:42 +0000
Message-ID: <420304.c3010044473@nixpkgs.nixlore.dev>
In-Reply-To: <420304@nixpkgs.nixlore.dev>
References: <420304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420304#issuecomment-3010044473
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420304`
Commit: `7eca1ba8aa9cdfe604d3d64bfc89c2140262a7f5`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/5sip1sdpqm0qrkpmiim8v4avgh29izpd-vm-test-run-chromium-ungoogled
~~~
