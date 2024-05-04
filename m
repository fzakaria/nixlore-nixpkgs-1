From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 04 May 2024 21:15:35 +0000
Message-ID: <274052.rc1590154129@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441228813@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441228813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1590154129
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    pantalaimon = {
> +      inherit (cfg.pantalaimon) username;
> +
> +      use = cfg.pantalaimon.enable;
> +      password = "@PANTALAIMON_PASSWORD@"; # will be replaced in "generateConfig"
> +    };
> +  };

is this still relevant or did i fix this and not mark this as resolved?
