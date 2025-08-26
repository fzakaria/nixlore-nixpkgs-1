From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tiledb: 0.33.2 -> 0.34.0
Date: Tue, 26 Aug 2025 15:32:01 +0000
Message-ID: <422124.rc2301386097@nixpkgs.nixlore.dev>
In-Reply-To: <422124.rc2298836111@nixpkgs.nixlore.dev>
References: <422124@nixpkgs.nixlore.dev> <422124.rc2298836111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422124#discussion_r2301386097
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
> @@ -74,6 +77,8 @@ stdenv.mkDerivation rec {
>      cmake
>      python3
>      doxygen
> +    curl.dev

Indeed, it is. Removed `.dev`.
