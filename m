From: "postgnostic" <postgnostic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Wed, 20 Mar 2024 20:38:56 +0000
Message-ID: <296607.rc1532823231@nixpkgs.nixlore.dev>
In-Reply-To: <296607.rc1530439169@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.rc1530439169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1532823231
X-GitHub-Login: postgnostic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-hyprland.nix b/nixos/modules/programs/iio-hyprland.nix
> @@ -0,0 +1,23 @@
> [...]
> +    programs.iio-hyprland = {
> +      enable = mkOption {
> +        description = lib.mdDoc ''
> +          Enable this option to get iio.hyprland and get/start iio-sensor-proxy.
> +        '';
> +        type = types.bool;
> +        default = false;
> +      };

I've done this without the mdDoc for now, if markdown is to be added I will add it to my module accordingly.
