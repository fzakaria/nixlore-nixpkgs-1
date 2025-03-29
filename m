From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: 0.1.66 -> 0.1.68, add versionCheckHook, use finalAttrs pattern
Date: Sat, 29 Mar 2025 08:56:59 +0000
Message-ID: <394229.rc2019756632@nixpkgs.nixlore.dev>
In-Reply-To: <394229.r2727318960@nixpkgs.nixlore.dev>
References: <394229@nixpkgs.nixlore.dev> <394229.r2727318960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394229#discussion_r2019756632
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opnborg.nix b/nixos/modules/services/monitoring/opnborg.nix
> @@ -0,0 +1,103 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib;

We avoid adding with lib on the top and declare each things we need correctly.
