From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Thu, 31 Jul 2025 18:26:47 +0000
Message-ID: <409265.rc2246093561@nixpkgs.nixlore.dev>
In-Reply-To: <409265.rc2245961920@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.rc2245961920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2246093561
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
> @@ -188,6 +188,12 @@
> [...]
>      }
>    ];
> +  "compiler-rt/libc-free.patch" = [
> +    {
> +      after = "20";
> +      path = ../20;
> +    }
> +  ];

Done
