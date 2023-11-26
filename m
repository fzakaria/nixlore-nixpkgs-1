From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] edk2/OVMF: various fixes (cross), features (RISC-V), security updates (2023-11)
Date: Sun, 26 Nov 2023 01:15:39 +0000
Message-ID: <269877.r1749245932@nixpkgs.nixlore.dev>
In-Reply-To: <269877@nixpkgs.nixlore.dev>
References: <269877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269877#pullrequestreview-1749245932
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to cross compile for both aarch64 and riscv, but did not test either output.

Result of `nixpkgs-review pr 269877` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2
- edk2-uefi-shell
- incus
- lxd
- mkosi-full
- mkosi-full.dist
- multipass
- quickemu

-----

Result of `nixpkgs-review pr 269877` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2
- edk2-uefi-shell
- incus
- lxd
- mkosi-full
- mkosi-full.dist

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
