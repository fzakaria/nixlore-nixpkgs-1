From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: add setup hook and minor fixes
Date: Wed, 12 Mar 2025 16:33:06 +0000
Message-ID: <388079.rc1991881333@nixpkgs.nixlore.dev>
In-Reply-To: <388079.rc1990807954@nixpkgs.nixlore.dev>
References: <388079@nixpkgs.nixlore.dev> <388079.rc1990807954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388079#discussion_r1991881333
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -92,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/libsdl-org/sdl2-compat/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.zlib;
>      maintainers = with lib.maintainers; [ nadiaholmquist ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.all;

ah, good point. If it was previously unix it should be fine.
