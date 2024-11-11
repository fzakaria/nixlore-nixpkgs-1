From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phash: compilation fixes
Date: Mon, 11 Nov 2024 11:00:24 +0000
Message-ID: <354135.rc1836493446@nixpkgs.nixlore.dev>
In-Reply-To: <354135.rc1833956403@nixpkgs.nixlore.dev>
References: <354135@nixpkgs.nixlore.dev> <354135.rc1833956403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354135#discussion_r1836493446
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phash/default.nix b/pkgs/development/libraries/phash/default.nix
> @@ -24,6 +24,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-frISiZ89ei7XfI5F2nJJehfQZsk0Mlb4n91q/AiZ2vA=";
>    };
>  
> +  NIX_LDFLAGS = "-lfftw3_threads";
> +
> +  patches = [
> +    (fetchpatch {

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches.
