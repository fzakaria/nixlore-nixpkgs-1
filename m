From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.type-errors: fix build
Date: Fri, 22 Mar 2024 11:21:38 +0000
Message-ID: <297432.rc1535426394@nixpkgs.nixlore.dev>
In-Reply-To: <297432.rc1531891836@nixpkgs.nixlore.dev>
References: <297432@nixpkgs.nixlore.dev> <297432.rc1531891836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297432#discussion_r1535426394
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2984,4 +2984,6 @@ self: super: {
>      hash = "sha256-hT4IZw70DxTw6iMofQHjPycz6IE6U76df72ftR2UB6Q=";
>    }) (super.HaskellNet-SSL.override { connection = self.crypton-connection; });
>  
> +  type-errors = dontCheck super.type-errors;

```suggestion
  # https://github.com/isovector/type-errors/issues/9
  type-errors = dontCheck super.type-errors;
```
