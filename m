From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iscc: 6.2.2 -> 6.4.1
Date: Sat, 06 Sep 2025 05:01:31 +0000
Message-ID: <390108.rc2326518877@nixpkgs.nixlore.dev>
In-Reply-To: <390108.rc2314193376@nixpkgs.nixlore.dev>
References: <390108@nixpkgs.nixlore.dev> <390108.rc2314193376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390108#discussion_r2326518877
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
> @@ -14,23 +13,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "innoextract";
> -  version = "1.9";
> +  version = "0-unstable-2025-02-06";

Fixed.
