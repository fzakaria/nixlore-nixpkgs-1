From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 27 Dec 2023 13:42:21 +0000
Message-ID: <271342.rc1437050324@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430858541@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430858541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437050324
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ryzen-smu.nix b/nixos/modules/hardware/ryzen-smu.nix
> @@ -0,0 +1,26 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.ryzen_smu;
> +  ryzen_smu = config.boot.kernelPackages.ryzen_smu;

> I would like to add a warn for users installing `ryzenadj`

What's your point of view @rhendric ? I'm sorry to bother you, I thought you might be interested in this PR as `ryzenadj` 's maintainer.
