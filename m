From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 134.0.6998.35-1 -> 134.0.6998.88-1
Date: Thu, 13 Mar 2025 22:32:58 +0000
Message-ID: <389596.c2722827327@nixpkgs.nixlore.dev>
In-Reply-To: <389596@nixpkgs.nixlore.dev>
References: <389596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389596#issuecomment-2722827327
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389596`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/317j0l95ypvjxpzfx9yjdx8lc0v7l7sp-vm-test-run-chromium-ungoogled
~~~
