From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Sun, 14 Jan 2024 16:27:10 +0000
Message-ID: <280572.rc1451763571@nixpkgs.nixlore.dev>
In-Reply-To: <280572.rc1450945528@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.rc1450945528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1451763571
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ libllvm libxml2 ];
> +
> +  ninjaFlags = [ "-v " ];
> +  cmakeFlags = [
> +    "-DLLVM_BUILD_TOOLS=ON"

ahhh interesting, but just to follow the same style as other modules in the llvm dir let's keey it this way
