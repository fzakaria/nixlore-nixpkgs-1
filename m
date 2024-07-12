From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Fri, 12 Jul 2024 13:09:19 +0000
Message-ID: <324444.rc1675857229@nixpkgs.nixlore.dev>
In-Reply-To: <324444.rc1665095530@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.rc1665095530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1675857229
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation/package.nix b/pkgs/by-name/em/emulationstation/package.nix
> @@ -1,31 +1,32 @@
> [...]
> +  pkg-config,
> +  rapidjson,
> +  stdenv,
> +  # Configurable options
> +  sources ? callPackage ./sources.nix { },
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {

Unused attributes should be removed
