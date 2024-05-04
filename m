From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wastebin: fix typo
Date: Sat, 04 May 2024 04:29:46 +0000
Message-ID: <308966.rc1589881880@nixpkgs.nixlore.dev>
In-Reply-To: <308966.patch.c46effbdf01d@nixpkgs.nixlore.dev>
References: <308966@nixpkgs.nixlore.dev> <308966.patch.c46effbdf01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308966#discussion_r1589881880
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
> @@ -10,7 +10,7 @@ in
>  
>    options.services.wastebin = {
>  
> -    enable = mkEnableOption "Wastenbin pastebin service";
> +    enable = mkEnableOption "Wastebin pastebin service";

nit:
```suggestion
    enable = mkEnableOption "Wastebin, a pastebin service";
```
