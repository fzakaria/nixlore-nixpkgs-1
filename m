From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: switch to finalAttrs pattern
Date: Thu, 26 Jun 2025 14:15:47 +0000
Message-ID: <420254.rc2169184308@nixpkgs.nixlore.dev>
In-Reply-To: <420254@nixpkgs.nixlore.dev>
References: <420254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420254#discussion_r2169184308
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
> @@ -6,7 +6,7 @@
>    pkg-config,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Please remove this. It's unused
