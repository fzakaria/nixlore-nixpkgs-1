From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Sun, 02 Feb 2025 19:42:30 +0000
Message-ID: <376418.rc1938562990@nixpkgs.nixlore.dev>
In-Reply-To: <376418.patch.39003ad9d710@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.patch.39003ad9d710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1938562990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -7,6 +7,7 @@
>  
>  let
>  
> +  inherit (lib.meta) getExe';
>    inherit (lib.options) literalExpression mkEnableOption mkOption;
>    inherit (lib.types)

Sorting this by category is not useful
