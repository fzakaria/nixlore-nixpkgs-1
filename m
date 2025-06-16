From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Mon, 16 Jun 2025 16:08:36 +0000
Message-ID: <402480.rc2150374942@nixpkgs.nixlore.dev>
In-Reply-To: <402480.patch.b7ac3d5e82b7@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.patch.b7ac3d5e82b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2150374942
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2022_0.nix b/pkgs/development/libraries/tbb/2022_0.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2022.0.0";
> +  version = "2022.1.0";

Please update the filename to reflect the version change: `2022_0.nix` -> `2022_1.nix`.

Also the top-level definition will need to be updated to point to the new file:

https://github.com/Saterfield990/nixpkgs/blob/69fe759b6328afd507c3b984d1e1d2bc1dc6ba5c/pkgs/top-level/all-packages.nix#L6106
