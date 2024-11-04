From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_geolite-legacy:_20230901_=E2=86=92_20240720?=
Date: Mon, 04 Nov 2024 16:32:30 +0000
Message-ID: <353668.rc1828028682@nixpkgs.nixlore.dev>
In-Reply-To: <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
References: <353668@nixpkgs.nixlore.dev> <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353668#discussion_r1828028682
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/geolite-legacy/default.nix b/pkgs/data/misc/geolite-legacy/default.nix
> @@ -2,17 +2,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "geolite-legacy";
> -  version = "20230901";
> +  version = "20240720";
>  
>    # We use Arch Linux package as a snapshot, because upstream database is updated in-place.
>    geoip = fetchurl {

If you use `fetchzip` instead the tar commands from build should become unnecessary

Dont forget to change the hash for both source and extra again
