From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Sat, 10 Feb 2024 01:57:50 +0000
Message-ID: <286518.rc1484930131@nixpkgs.nixlore.dev>
In-Reply-To: <286518.rc1479902326@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.rc1479902326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1484930131
X-GitHub-Login: infinisil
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

Since [very recently](https://github.com/NixOS/nix/pull/9762) Nix now calls this a "package" or "package attribute set": https://nixos.org/manual/nix/stable/glossary.html#package

But I'm not a fan of it because it confuses it with Nixpkgs notion of a package
