From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 16:33:17 +0000
Message-ID: <330191.rc1693329019@nixpkgs.nixlore.dev>
In-Reply-To: <330191.patch.ee0e3fb5405c@nixpkgs.nixlore.dev>
References: <330191@nixpkgs.nixlore.dev> <330191.patch.ee0e3fb5405c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330191#discussion_r1693329019
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -51,18 +51,9 @@ stdenv.mkDerivation {
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-WSce9X6sLZmGM5F0ZkK54VqpIy8u1VB0e9/l78co29M=";
> +    hash = "sha256-nS8nhkNGGb2oAJKfr/MIAZjAwMxBGbNd16/CkEtv67I=";
>    };
>  
> -  patches = [
> -    (fetchpatch2 {

Remove `fetchpatch2` from top level as well.
