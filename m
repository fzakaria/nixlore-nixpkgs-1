From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.mlir: cleanup
Date: Sat, 24 Feb 2024 04:40:41 +0000
Message-ID: <291050.rc1501343151@nixpkgs.nixlore.dev>
In-Reply-To: <291050.patch.023bc57dcc9a@nixpkgs.nixlore.dev>
References: <291050@nixpkgs.nixlore.dev> <291050.patch.023bc57dcc9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291050#discussion_r1501343151
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -17,22 +17,28 @@ stdenv.mkDerivation rec {
>    src = runCommand "${pname}-src-${version}" {} ''

I'd prefer to keep `pname` here, but let me know if it should be replaced by `mlir`.
