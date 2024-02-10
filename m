From: "Elfahor" <Elfahor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Sat, 10 Feb 2024 17:11:58 +0000
Message-ID: <284311.rc1485203569@nixpkgs.nixlore.dev>
In-Reply-To: <284311.rc1479341079@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev> <284311.rc1479341079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#discussion_r1485203569
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -31,6 +31,12 @@ in {
>          description = lib.mdDoc "Open ports in the firewall for the Ombi web interface.";
>        };
>  
> +      baseUrl = mkOption {
> +        type = types.str;
> +        default = "/";
> +        description = lib.mdDoc "The base URL for the Ombi web interface.";

Do you want me to remove it from all the options in the module, or only for the one I added?
