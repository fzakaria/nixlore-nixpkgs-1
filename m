From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: add setup hook and minor fixes
Date: Thu, 13 Mar 2025 16:30:53 +0000
Message-ID: <388079.rc1993905120@nixpkgs.nixlore.dev>
In-Reply-To: <388079.rc1986172999@nixpkgs.nixlore.dev>
References: <388079@nixpkgs.nixlore.dev> <388079.rc1986172999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388079#discussion_r1993905120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      cmake
> -    ninja

For some big applications it really makes a difference but regardless I would just leave it here as we plan to use ninja for everything cmake related anyway.
