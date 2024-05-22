From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 12:12:50 +0000
Message-ID: <312268.rc1609839706@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609463577@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609463577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609839706
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -177,7 +177,21 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = config.fonts.packages;
> +    programs.steam.extraPackages = config.fonts.packages ++ (

That is an entirely different issue, and it should have been fixed by the buildFHSEnv changes a long time ago. Can you find or file a new issue for whatever gamescope behavior you're seeing?
