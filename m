From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Fri, 12 Jan 2024 22:53:32 +0000
Message-ID: <280572.rc1450994756@nixpkgs.nixlore.dev>
In-Reply-To: <280572.rc1450945983@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.rc1450945983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1450994756
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mlir";
> +  inherit version doCheck;
> +
> +  # Blank llvm dir just so relative path works
> +  src = runCommand "${pname}-src-${version}" {} ''

I followed the same pattern from other packages.
