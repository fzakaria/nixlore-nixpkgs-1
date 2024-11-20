From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
Date: Wed, 20 Nov 2024 02:30:32 +0000
Message-ID: <354107.rc1849415641@nixpkgs.nixlore.dev>
In-Reply-To: <354107.patch.2de1b4b14e17@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev> <354107.patch.2de1b4b14e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107#discussion_r1849415641
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -154,29 +163,30 @@ in
>        hash = "sha256-E4zEKm4tMhovOJKc1/FXZCLQvA+Jt5SC0O2C6SEvZjI=";
>      })
>      ./14/fixup-gcc-14-darwin-aarch64-support.patch
> +    ./cfi_startproc-reorder-label-2.diff

```suggestion
```

there shouldn't be a `.cfi_startproc-reorderxxxx` patch for gcc-14. it was included as part of the Iains patch set.
