From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highctidh: init at 1.0.2025051200
Date: Wed, 08 Jul 2026 02:51:04 +0000
Message-ID: <394284.rc3540913893@nixpkgs.nixlore.dev>
In-Reply-To: <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev> <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284#discussion_r3540913893
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      "mips-linux"
> +      "mipsel-linux"
> +      "mips64-linux"
> +      "mips64el-linux"
> +      "powerpc64-linux"
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +      "s390x-linux"

@ioerror do you think this should be `lib.platforms.linux` instead?

```nix
[
  "aarch64-linux"
  "arc-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "sh4-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
]
```
