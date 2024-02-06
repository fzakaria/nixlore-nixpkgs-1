From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 06 Feb 2024 14:44:42 +0000
Message-ID: <286518.rc1479953593@nixpkgs.nixlore.dev>
In-Reply-To: <286518.rc1479902326@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.rc1479902326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1479953593
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1070,30 +1070,29 @@ rec {
>      else concatMapStringsSep "." escapeNixIdentifier path;
>  
>  
> -  /* Get a package output.
> +  /* Get the output derivation with specific name of a package.

Also `pkgs.openssl.bin.bin.bin.bin.bin.bin.bin` exists which kind of shows that its self referencing as you stated... kind of confusing....
