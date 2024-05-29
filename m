From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 19:22:08 +0000
Message-ID: <315674.rc1619371232@nixpkgs.nixlore.dev>
In-Reply-To: <315674.rc1619189345@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev> <315674.rc1619189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#discussion_r1619371232
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -172,6 +185,8 @@ in {
>        };
>      };
>  
> +    programs.steam.extraPackages = cfg.fontPackages;

Yes, and this can affect all users, not just CJK or non-latin scripts.
