From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 07:46:42 +0000
Message-ID: <312268.rc1609462661@nixpkgs.nixlore.dev>
In-Reply-To: <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609462661
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -69,6 +75,19 @@ in {
>        '';
>      };
>  
> +    extraPackages = lib.mkOption {

This should probably be a function as well, no?
