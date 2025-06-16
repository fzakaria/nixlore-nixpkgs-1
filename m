From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.9.0 -> 2.9.2
Date: Mon, 16 Jun 2025 09:08:13 +0000
Message-ID: <417043.rc2149432471@nixpkgs.nixlore.dev>
In-Reply-To: <417043.rc2148828957@nixpkgs.nixlore.dev>
References: <417043@nixpkgs.nixlore.dev> <417043.rc2148828957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417043#discussion_r2149432471
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
> @@ -7,17 +7,17 @@
> [...]
>    boost,
> -  catch2,
> +  catch2_3,
>  }:
>  stdenv.mkDerivation {
>    pname = "libbgcode";
> -  version = "2023-11-16";
> +  version = "2025-02-19";

fixed
