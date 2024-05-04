From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 04 May 2024 19:53:11 +0000
Message-ID: <274052.rc1590110289@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1590107616@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1590107616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1590110289
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,272 @@
> [...]
> +            '';
> +            default = {};
> +            type = lib.types.submodule {
> +              freeformType = format.type;
> +              options = {
> +                use = lib.mkOption {
> +                  type = lib.types.bool;
> +                  default = if cfg.pantalaimon.enable then true else false;

what would you recommend I put as defaultText? just the string "cfg.pantalaimon.enable"?
