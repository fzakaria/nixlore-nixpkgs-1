From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Wed, 02 Oct 2024 16:19:28 +0000
Message-ID: <341414.rc1784853688@nixpkgs.nixlore.dev>
In-Reply-To: <341414.rc1784826094@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev> <341414.rc1784826094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#discussion_r1784853688
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -639,6 +645,22 @@ in
>          '';
>        };
>  
> +      mimeTypes = mkOption {
> +        type = with types; submodule {
> +          freeformType = types.attrsOf (types.listOf str);
> +        };
> +        default = {};

error: A definition for option `services.nginx.mimeTypes' is not of type `attribute set of list of string'.
