From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 13:55:52 +0000
Message-ID: <333390.rc1734734283@nixpkgs.nixlore.dev>
In-Reply-To: <333390.rc1734610257@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.rc1734610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734734283
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      description = ''
> +        Include theme from https://codeberg.org/dnkl/foot/src/branch/master/themes.
> +      '';
> +    };
> +
> +    enableBashIntergration = lib.mkEnableOption "foot bash integration";
> +    enableFishIntergration = lib.mkEnableOption "foot fish integration";
> +    enableZshIntergration = lib.mkEnableOption "foot zsh integration";

> Examples: direnv, thefuck, autojump.

All these modules basically follow my suggestion :)
