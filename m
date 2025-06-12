From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 137.0.7151.68-1 -> 137.0.7151.103-1
Date: Thu, 12 Jun 2025 12:50:13 +0000
Message-ID: <415978.c2966590683@nixpkgs.nixlore.dev>
In-Reply-To: <415978@nixpkgs.nixlore.dev>
References: <415978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415978#issuecomment-2966590683
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415978`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/dn3f3zfa6559vz8aqldsv2zm1z68x7vx-vm-test-run-chromium-ungoogled
~~~
