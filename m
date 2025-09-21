From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Sun, 21 Sep 2025 13:46:44 +0000
Message-ID: <330037.rc2366238403@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc2347245079@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc2347245079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r2366238403
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -12,6 +12,7 @@
>    python3,
>    libcxx,
>    enableShared ? !stdenv.hostPlatform.isStatic,
> +  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,

NixOS/nixpkgs#431439
