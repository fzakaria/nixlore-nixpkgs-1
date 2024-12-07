From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/writefreely: add `services.writefreely.oauth` options
Date: Sat, 07 Dec 2024 21:37:52 +0000
Message-ID: <319138.rc1874567517@nixpkgs.nixlore.dev>
In-Reply-To: <319138.patch.c4081548ce83@nixpkgs.nixlore.dev>
References: <319138@nixpkgs.nixlore.dev> <319138.patch.c4081548ce83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319138#discussion_r1874567517
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -258,6 +281,92 @@ in {
>        };
>      };
>  
> +    oauth = {
> +      enable = lib.mkEnableOption "Enable generic OAuth authentication";

mkEnableOption already adds a preamble to the description, so we can change this to just specify "generic OAuth".
