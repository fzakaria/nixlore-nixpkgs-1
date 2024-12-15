From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlton: fix and enable strictDeps
Date: Sun, 15 Dec 2024 12:42:24 +0000
Message-ID: <362408.r2504547851@nixpkgs.nixlore.dev>
In-Reply-To: <362408@nixpkgs.nixlore.dev>
References: <362408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362408#pullrequestreview-2504547851
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362408`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- c0
- mlkit
- mltonHEAD
- smlfut
- urweb

  :white_check_mark: 9 packages built:

- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlton (mlton20210117)
- redprl
- smlfmt
- smlpkg

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- c0

  :white_check_mark: 14 packages built:

- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlkit
- mlton (mlton20210117)
- mlton20180207
- mltonHEAD
- redprl
- smlfmt
- smlfut
- smlpkg
- urweb

Failed packages also broken on master:

https://hydra.nixos.org/build/281476849
https://hydra.nixos.org/build/282044109
https://hydra.nixos.org/build/281474327
https://hydra.nixos.org/build/282044166
https://hydra.nixos.org/build/281475452

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
