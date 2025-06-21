From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 137.0.7151.103-1 -> 137.0.7151.119-1
Date: Sat, 21 Jun 2025 03:08:56 +0000
Message-ID: <418581.c2993280311@nixpkgs.nixlore.dev>
In-Reply-To: <418581@nixpkgs.nixlore.dev>
References: <418581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418581#issuecomment-2993280311
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418581`
Commit: `2b6ccc7150144117466645f96c098d7873622e99`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/zixc4p3m22qp36mmyibgvhkips46imz7-vm-test-run-chromium-ungoogled
~~~
