From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 136.0.7103.113-1 -> 137.0.7151.55-1
Date: Thu, 29 May 2025 19:15:44 +0000
Message-ID: <411928.c2920344953@nixpkgs.nixlore.dev>
In-Reply-To: <411928@nixpkgs.nixlore.dev>
References: <411928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411928#issuecomment-2920344953
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411928`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/7bzkkwzrd15jkmx677nczzir8nj7z893-vm-test-run-chromium-ungoogled
~~~
