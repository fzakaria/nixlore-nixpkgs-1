From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kmscon: add package option
Date: Tue, 09 Sep 2025 13:42:01 +0000
Message-ID: <400296.rc2333677760@nixpkgs.nixlore.dev>
In-Reply-To: <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
References: <400296@nixpkgs.nixlore.dev> <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400296#discussion_r2333677760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -68,11 +63,7 @@ in
> [...]
>        };
>  
> -      useXkbConfig = mkOption {
> -        description = "Configure keymap from xserver keyboard settings.";
> -        type = types.bool;
> -        default = false;
> -      };
> +      useXkbConfig = mkEnableOption "configure keymap from xserver keyboard settings.";

This now reads rather odd.

> Whether to enable configure keymap from xserver keyboard settings..
