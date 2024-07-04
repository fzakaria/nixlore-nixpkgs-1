From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Thu, 04 Jul 2024 04:24:17 +0000
Message-ID: <324444.rc1665095530@nixpkgs.nixlore.dev>
In-Reply-To: <324444.patch.b88906ab32d6@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.patch.b88906ab32d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1665095530
X-GitHub-Login: kini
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

Perhaps `finalAttrs` is no longer needed?
