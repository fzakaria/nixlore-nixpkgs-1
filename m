From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freewheeling: fix build
Date: Wed, 07 May 2025 21:18:02 +0000
Message-ID: <404620.rc2078510108@nixpkgs.nixlore.dev>
In-Reply-To: <404620.patch.296779eaedc8@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev> <404620.patch.296779eaedc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620#discussion_r2078510108
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
> @@ -54,20 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    libX11
> +    nettle
>    ];
> -  env.NIX_CFLAGS_COMPILE = toString (
> -    makeSDLFlags [
> -      SDL
> -      SDL_ttf
> -      SDL_gfx

Were these possibly needed in a previous version and just never removed? Same with some other dependencies you appear to have been able to just remove..
