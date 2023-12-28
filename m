From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 01:59:06 +0000
Message-ID: <271342.rc1437327067@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430858541@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430858541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437327067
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

> Rather than warning users when they happen to have one package installed, we probably need a wiki to recommend packages users can try. [The arch wiki is actually pretty good](https://wiki.archlinux.org/title/Ryzen), it mentions both RyzenAdj and ryzen_smu, and led me to a number of other ryzen utilities.

I agree  with it now.
