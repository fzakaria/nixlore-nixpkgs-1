From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Tue, 19 Dec 2023 02:57:33 +0000
Message-ID: <271342.rc1430858541@nixpkgs.nixlore.dev>
In-Reply-To: <271342.r1788015627@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.r1788015627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1430858541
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

I would like to add a warn for users installing `ryzenadj`

see: https://github.com/Cryolitia/nixpkgs/commit/3ad727527e6812d99ccd9670ae4fc7fc9c494d8b#diff-cfa37d3b44e600d07a4205281c998e804ef83b678a07590f509e8b42c1af4049R9
