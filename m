From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Sun, 23 Mar 2025 18:08:16 +0000
Message-ID: <274836.rc2009188340@nixpkgs.nixlore.dev>
In-Reply-To: <274836.patch.491d1a58ad0d@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev> <274836.patch.491d1a58ad0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#discussion_r2009188340
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL1/package.nix b/pkgs/by-name/sd/SDL1/package.nix
> @@ -143,13 +133,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  };
>  
>    meta = {
>      homepage = "http://www.libsdl.org/";
>      description = "Cross-platform multimedia library";
>      license = lib.licenses.lgpl21;
>      mainProgram = "sdl-config";
> +    changelog = "https://github.com/libsdl-org/SDL-1.2/blob/${finalAttrs.src.rev}/WhatsNew";

is this stable with overrides?
