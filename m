From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Fri, 30 May 2025 13:39:35 +0000
Message-ID: <398727.rc2115951064@nixpkgs.nixlore.dev>
In-Reply-To: <398727.r2881399414@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.r2881399414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2115951064
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -147,172 +147,161 @@ let
> [...]
> -      license = with lib.licenses; [
> -        mit
> -        ncsa
> -      ];
> -    };
> -  }
> -  // (
> -    if (lib.versionOlder release_version "16" || lib.versionAtLeast release_version "17") then

Have you checked why this was specifically not done on LLVM 16?
