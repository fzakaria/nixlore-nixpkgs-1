From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Thu, 25 Jan 2024 12:41:41 +0000
Message-ID: <283592.rc1466315836@nixpkgs.nixlore.dev>
In-Reply-To: <283592.rc1465826135@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.rc1465826135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1466315836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -27,11 +43,24 @@ stdenv.mkDerivation rec {
>    configureFlags = lib.optional enableSdl2 "--enable-sdl2";
>  
>    installFlags = [ "bindir=$(out)/bin" ];
> +}
> +else stdenv.mkDerivation {

@wegank: Thanks for pointing this out, updated
