From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.mlir: refactor
Date: Thu, 03 Apr 2025 09:21:26 +0000
Message-ID: <394794.rc2026567371@nixpkgs.nixlore.dev>
In-Reply-To: <394794.patch.9e4a31c482ee@nixpkgs.nixlore.dev>
References: <394794@nixpkgs.nixlore.dev> <394794.patch.9e4a31c482ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394794#discussion_r2026567371
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -1,27 +1,23 @@
> [...]
> +, monorepoSrc
> +, runCommand
> +, cmake
> +, ninja
> +, libxml2
> +, libllvm
> +, version
> +, devExtraCmakeFlags ? []

This reformatting is in the "move doCheck" commit — probably shouldn't be.
