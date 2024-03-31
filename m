From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10-riscv64-linux on qemu
Date: Sun, 31 Mar 2024 23:13:59 +0000
Message-ID: <300550.c2028943011@nixpkgs.nixlore.dev>
In-Reply-To: <300550@nixpkgs.nixlore.dev>
References: <300550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300550#issuecomment-2028943011
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this failure on RISC-V hardware. With [this configuration](https://github.com/AlexandreTunstall/nixos-riscv/tree/724448dba476585b466052c2b909ca307a6cf017), the following command runs just fine:

```
nix build .#nixosConfigurations.nixos.pkgs.diffutils
```

Could this be an issue with the emulator you're using or a result of [my platform-specific customisations](https://github.com/AlexandreTunstall/nixos-riscv/blob/724448dba476585b466052c2b909ca307a6cf017/modules/arch/default.nix)?
