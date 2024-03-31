From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ut1999: add x86_64-darwin, aarch64-linux, i686-linux support, innoextract: enable on darwin
Date: Sun, 31 Mar 2024 07:23:16 +0000
Message-ID: <300203.rc1545567142@nixpkgs.nixlore.dev>
In-Reply-To: <300203.rc1545551546@nixpkgs.nixlore.dev>
References: <300203@nixpkgs.nixlore.dev> <300203.rc1545551546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300203#discussion_r1545567142
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -102,7 +108,7 @@ in stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Unreal Tournament GOTY (1999) with the OldUnreal patch.";
>      license = licenses.unfree;
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];

Interesting, I was not aware of this pattern.
