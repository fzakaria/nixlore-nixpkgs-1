From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Fri, 16 Aug 2024 12:54:48 +0000
Message-ID: <335110.rc1719805070@nixpkgs.nixlore.dev>
In-Reply-To: <335110.rc1719799039@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev> <335110.rc1719799039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#discussion_r1719805070
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -141,7 +141,7 @@ let
>      };
>  
>      showDerivationWarnings = mkOption {
> -      type = types.listOf (types.enum [ "maintainerless" ]);
> +      type = types.listOf (types.enum [ "maintainerless" "unstructured-arrays" ]);
>        default = [];

Ah yes, I should have read beyond `type = ...` 🤦🏻
