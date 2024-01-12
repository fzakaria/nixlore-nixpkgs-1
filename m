From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Fri, 12 Jan 2024 21:36:40 +0000
Message-ID: <280572.rc1450946065@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1450946065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p "$out"
> +    cp -r ${monorepoSrc}/cmake "$out"
> +    cp -r ${monorepoSrc}/${pname} "$out"
> +    cp -r ${monorepoSrc}/third-party "$out/third-party"
> +    mkdir -p "$out/llvm"
> +  '';
> +
> +  sourceRoot = "${src.name}/${pname}";

https://github.com/NixOS/nixpkgs/pull/278611

```suggestion
  sourceRoot = "${src.name}/mlir";
```
