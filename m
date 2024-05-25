From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adguard-exporter: init at 0-unstable-2020-11-07, add service
Date: Sat, 25 May 2024 10:32:39 +0000
Message-ID: <314291.rc1614547502@nixpkgs.nixlore.dev>
In-Reply-To: <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev> <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291#discussion_r1614547502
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
> +  options.services.prometheus.adguard = {

```suggestion
  options.services.prometheus.exporters.adguard = {
```
