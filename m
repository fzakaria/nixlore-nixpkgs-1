From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Wed, 14 Aug 2024 15:44:07 +0000
Message-ID: <328634.rc1717172759@nixpkgs.nixlore.dev>
In-Reply-To: <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev> <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#discussion_r1717172759
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
> @@ -2,7 +2,13 @@
> [...]
> -{ lib, pkgs, newScope, apps }:
> +{
> +  lib
> +, pkgs
> +, newScope
> +, apps
> +, callPackage
> +}:

The formatting looks weird. If we format stuff, we should use the rfc-compliant formatter.
