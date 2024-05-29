From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 16:45:18 +0000
Message-ID: <315674.rc1619196759@nixpkgs.nixlore.dev>
In-Reply-To: <315674.rc1619189345@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev> <315674.rc1619189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#discussion_r1619196759
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -172,6 +185,8 @@ in {
>        };
>      };
>  
> +    programs.steam.extraPackages = cfg.fontPackages;


It should fix the CJK font display on Steam and introduce no other side effects. Whether to treat it as a breaking or fix commit depends on you. I just open it to discuss.
