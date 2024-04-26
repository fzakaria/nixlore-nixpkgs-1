From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove some unnecessary parens
Date: Fri, 26 Apr 2024 12:09:29 +0000
Message-ID: <306957.rc1580937592@nixpkgs.nixlore.dev>
In-Reply-To: <306957.rc1580934552@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev> <306957.rc1580934552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957#discussion_r1580937592
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -41,11 +41,11 @@ let
> [...]
>        coq-record-update = callPackage ../development/coq-modules/coq-record-update { };
> -      coqeal = callPackage ../development/coq-modules/coqeal (
> +      coqeal = callPackage ../development/coq-modules/coqeal 
>          (lib.optionalAttrs (lib.versions.range "8.13" "8.14" self.coq.coq-version) {
>            bignums = self.bignums.override { version = "${self.coq.coq-version}.0"; };
>          })
> -      );
> +      ;

This should be ignored then.  "double" parenthesized !
