From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Fri, 26 Jul 2024 03:35:39 +0000
Message-ID: <329946.rc1692445705@nixpkgs.nixlore.dev>
In-Reply-To: <329946.patch.b56adcaac715@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.patch.b56adcaac715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1692445705
X-GitHub-Login: samuela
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

leave this as it was, esp no period. see https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-description
