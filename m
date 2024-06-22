From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Sat, 22 Jun 2024 11:58:01 +0000
Message-ID: <318620.rc1649686312@nixpkgs.nixlore.dev>
In-Reply-To: <318620.rc1649270210@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.rc1649270210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649686312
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

This package has already not been updated in like 5 years, I'd rather just get any  recent version merged than bikeshedding about update-scripts to be honest..

I fixed the other comments you had, but I would prefer to just stay on the version and method we have and not do any more big changes, something like update scripts might be a thing for a future follow-up in my opinion
