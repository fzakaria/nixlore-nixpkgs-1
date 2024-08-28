From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 14:51:58 +0000
Message-ID: <333390.rc1734840343@nixpkgs.nixlore.dev>
In-Reply-To: <333390.rc1734838525@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.rc1734838525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734840343
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    enableBashIntegration = lib.mkEnableOption "foot bash integration" // {
> +      enable = true;
> +      example = false;
> +    };
> +
> +    enableFishIntegration = lib.mkEnableOption "foot fish integration" // {
> +      enable = config.programs.fish.enable;

:shrug: You are right. But I didn't disable the sandbox.
