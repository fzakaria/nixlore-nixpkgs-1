From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 131.0.6778.108-1 -> 131.0.6778.139-1
Date: Thu, 12 Dec 2024 20:35:54 +0000
Message-ID: <364639.c2539966645@nixpkgs.nixlore.dev>
In-Reply-To: <364639@nixpkgs.nixlore.dev>
References: <364639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364639#issuecomment-2539966645
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364639`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/bqhszcl49fi9kyakg0wvzgmgxg1xw2a8-vm-test-run-chromium-ungoogled
~~~
