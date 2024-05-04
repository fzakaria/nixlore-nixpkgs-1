From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 12:31:14 +0000
Message-ID: <307808.rc1589978103@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589854646@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589854646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589978103
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,75 @@
> [...]
> +          };
> +
> +        };
> +      };
> +    };
> +  };
> +  config = mkIf cfg.enable {
> +    users.users.quickwit = {

I suspect it's https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105534322. I think that is probably wrong, I will comment there.
