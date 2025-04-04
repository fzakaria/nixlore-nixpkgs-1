From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Fri, 04 Apr 2025 19:36:30 +0000
Message-ID: <395892.rc2029341553@nixpkgs.nixlore.dev>
In-Reply-To: <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2029341553
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # https://github.com/JohnnyMorganz/luau-lsp/issues/743#issuecomment-2293315812
> +  patches = [ ./cmakelists.patch ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +

```suggestion
```
That's default, see https://github.com/NixOS/nixpkgs/blob/0f3dfda1e5b65541000b3f03109da3bd3634bc9c/pkgs/by-name/cm/cmake/setup-hook.sh#L109
