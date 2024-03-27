From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 27 Mar 2024 19:36:17 +0000
Message-ID: <296284.rc1541920418@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1541909380@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1541909380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1541920418
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/lld/default.nix b/pkgs/development/compilers/llvm/18/lld/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  sourceRoot = "${src.name}/${pname}";
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ libllvm libxml2 ];
> +
> +  patches = [
> +    ./gnu-install-dirs.patch
> +  ];

I believe so
