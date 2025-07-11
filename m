From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 11:39:34 +0000
Message-ID: <392292.rc2200499133@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191781041@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191781041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200499133
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -30,7 +30,9 @@
>          "network-online.target"
>        ];
>      };
> -  };
>  
> -  meta.maintainers = with lib.maintainers; [ yureien ];

> Please don't remove the existing maintainer unless they would like to drop maintainership. In case they actually do wish to drop it, they should also acknowledge this PR.

I'm sorry I did not know the rule. This will be fix in the next commit.
