From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 20 Dec 2023 12:07:56 +0000
Message-ID: <271342.rc1432635191@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430858541@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430858541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1432635191
X-GitHub-Login: PhDyellow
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

Does `ryzenadj` use `ryzen_smu` at all?
Does `ryzen_smu` work with laptop CPUs?
 I put this PR together because `RyzenAdj` refused to work with my desktop AMD CPU.
