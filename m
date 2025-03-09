From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: symlink package config specification file into sdl.pc
Date: Sun, 09 Mar 2025 06:40:53 +0000
Message-ID: <388304.rc1986231838@nixpkgs.nixlore.dev>
In-Reply-To: <388304.rc1986228357@nixpkgs.nixlore.dev>
References: <388304@nixpkgs.nixlore.dev> <388304.rc1986228357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388304#discussion_r1986231838
X-GitHub-Login: GrimmTheShrimp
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

Done.
