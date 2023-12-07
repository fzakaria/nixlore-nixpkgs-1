From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 23:45:55 +0000
Message-ID: <272764.rc1419773699@nixpkgs.nixlore.dev>
In-Reply-To: <272764.rc1419758893@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.rc1419758893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419773699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -275,6 +275,22 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    anyBool = mkOptionType {

`boolOr` sounds too much like `nullOr`. People might expect `boolOr str` to be a boolean or a string.

I like `boolByOr` or `boolMergedByOr`
