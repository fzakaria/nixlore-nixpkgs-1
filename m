From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Fri, 22 Mar 2024 18:46:47 +0000
Message-ID: <296284.rc1536042916@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.c635984e73c4@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.c635984e73c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536042916
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/clang/default.nix b/pkgs/development/compilers/llvm/18/clang/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    outputs = [ "out" "lib" "dev" "python" ];
> +
> +    postInstall = ''
> +      ln -sv $out/bin/clang $out/bin/cpp
> +
> +      mkdir -p $lib/lib/clang
> +      mv $lib/lib/${lib.versions.major version} $lib/lib/clang/${lib.versions.major version}

```suggestion
```
