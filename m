From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Fri, 21 Jun 2024 20:32:48 +0000
Message-ID: <318620.rc1649404965@nixpkgs.nixlore.dev>
In-Reply-To: <318620.rc1649270210@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.rc1649270210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649404965
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,32 +1,17 @@
> [...]
> -, gcc, python3Packages, perl, perlPackages, makeWrapper, fetchpatch
> -}:
> +, gcc, python3Packages, perl, perlPackages, makeWrapper, }:
>  
>  stdenv.mkDerivation rec {
>    pname = "john";
> -  version = "1.9.0-jumbo-1";
> +  version = "rolling-2404";

it is a version tag upstream at https://github.com/openwall/john-packages/releases/tag/rolling-2404

i don't have a strong opinion on it either way, i can still change it when I'm able to tomorrow if you think it's really important
