From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 21 Feb 2026 16:39:37 +0000
Message-ID: <384728.rc2836343821@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2836343821
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  wafConfigureFlags = [
> +    "-T release"
> +    "--sdl-use-pkgconfig"
> +  ]
> +  ++ lib.optionals stdenv.buildPlatform.is64bit [ "-8" ];
> +
> +  CFLAGS = "-I${SDL2.dev}/include/SDL2";

This seems unnecessary
```suggestion
```
