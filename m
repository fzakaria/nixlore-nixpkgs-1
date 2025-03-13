From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Thu, 13 Mar 2025 09:59:46 +0000
Message-ID: <386495.rc1993168469@nixpkgs.nixlore.dev>
In-Reply-To: <386495.patch.7aeac03f4002@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev> <386495.patch.7aeac03f4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1993168469
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -39,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>  
>    propagatedBuildInputs =
> -    [ SDL2 ]
> +    [
> +      libX11

Where does libx11 come from here? Was it propagated by normal SDL2 or something?
