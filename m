From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 24.02.0 -> 25.01.0
Date: Thu, 06 Feb 2025 13:15:30 +0000
Message-ID: <377536.rc1944706440@nixpkgs.nixlore.dev>
In-Reply-To: <377536.patch.cdc2070e3975@nixpkgs.nixlore.dev>
References: <377536@nixpkgs.nixlore.dev> <377536.patch.cdc2070e3975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377536#discussion_r1944706440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -71,26 +71,9 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
>    src = fetchurl {
>      url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
> -    hash = "sha256-GRh6P90F8z59YExHmcGD3lygEYZAyIs3DdzzE2NDIi4=";
> +    hash = "sha256-fu/BIiB7u9cqMDxeB0P0lB6K6GHiTc8FAeGM4dFBQRI=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
