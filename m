From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3 3.2.12 and sdl2-compat 2.32.56
Date: Mon, 05 May 2025 16:05:29 +0000
Message-ID: <404228.rc2073736763@nixpkgs.nixlore.dev>
In-Reply-To: <404228.rc2073594734@nixpkgs.nixlore.dev>
References: <404228@nixpkgs.nixlore.dev> <404228.rc2073594734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404228#discussion_r2073736763
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # allow as a drop in replacement for SDL2
>      # Can be removed after treewide switch from pkg-config to pkgconf
>      ln -s $dev/lib/pkgconfig/sdl2-compat.pc $dev/lib/pkgconfig/sdl2.pc
> +    ln -s $dev/lib/pkgconfig/sdl2-compat.pc $dev/lib/pkgconfig/sdl2_compat.pc

> I added it to resolve this error https://github.com/NixOS/nixpkgs/runs/41618542753 but this PR was still targetting `master` at the time, so I am unsure.

Should have been fixed in https://github.com/NixOS/nixpkgs/pull/395227
