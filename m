From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove some unnecessary parens
Date: Fri, 26 Apr 2024 12:06:22 +0000
Message-ID: <306957.rc1580934466@nixpkgs.nixlore.dev>
In-Reply-To: <306957.patch.33c721b293be@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev> <306957.patch.33c721b293be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957#discussion_r1580934466
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -26,11 +26,11 @@ let
> [...]
>        Cheerios = callPackage ../development/coq-modules/Cheerios {};
> -      CoLoR = callPackage ../development/coq-modules/CoLoR (
> +      CoLoR = callPackage ../development/coq-modules/CoLoR 
>          (lib.optionalAttrs (lib.versions.isEq self.coq.coq-version "8.13") {
>            bignums = self.bignums.override { version = "8.13.0"; };
>          })
> -      );
> +      ;

Too much space here?
