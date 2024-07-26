From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Fri, 26 Jul 2024 07:26:22 +0000
Message-ID: <329946.rc1692628571@nixpkgs.nixlore.dev>
In-Reply-To: <329946.rc1692445705@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.rc1692445705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1692628571
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -48,8 +51,7 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "tree" ];
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> -    description = "Tree is a library for working with nested data structures";
> +    description = "Tree is a library for working with nested data structures.";

Done
