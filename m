From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: symlink package config specification file into sdl.pc
Date: Sun, 09 Mar 2025 06:14:17 +0000
Message-ID: <388304.rc1986228357@nixpkgs.nixlore.dev>
In-Reply-To: <388304.patch.aa8bb5399126@nixpkgs.nixlore.dev>
References: <388304@nixpkgs.nixlore.dev> <388304.patch.aa8bb5399126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388304#discussion_r1986228357
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -50,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    setupHook = ./setup-hook.sh;
>  
> +  postInstall = ''
> +    # allow as a drop in replacement for SDL

Can you maybe add a comment saying we can remove this when we switch to pkgconf?
