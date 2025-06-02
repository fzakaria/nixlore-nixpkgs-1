From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Mon, 02 Jun 2025 14:11:25 +0000
Message-ID: <412902.c2930924054@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-2930924054
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412902 --extra-nixpkgs-config '{ cudaSupport = true; }'`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.libtorch-ffi
- haskellPackages.libtorch-ffi.doc

  :white_check_mark: 3 packages built:

- in-formant
- libtorch-bin
- libtorch-bin.dev
