From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adguard-exporter: init at 0-unstable-2020-11-07, add service
Date: Fri, 24 May 2024 14:15:00 +0000
Message-ID: <314291.rc1613554281@nixpkgs.nixlore.dev>
In-Reply-To: <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev> <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291#discussion_r1613554281
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
> @@ -0,0 +1,117 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.adguard-exporter;
> +in {
> +  options.services.adguard-exporter = {

Hey, don't we generally

![image](https://github.com/NixOS/nixpkgs/assets/42209822/a8f723c5-eb3b-41f4-b49d-0c230f2cd250)
