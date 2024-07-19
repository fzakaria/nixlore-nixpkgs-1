From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin: don't assume creation of user
Date: Fri, 19 Jul 2024 21:21:41 +0000
Message-ID: <328042.rc1684992316@nixpkgs.nixlore.dev>
In-Reply-To: <328042.rc1682051594@nixpkgs.nixlore.dev>
References: <328042@nixpkgs.nixlore.dev> <328042.rc1682051594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328042#discussion_r1684992316
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -1,45 +1,101 @@
> [...]
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
>  
>  with lib;

You left the `with lib;` in, I was asking you to remove it.

It's gone now, marking resolved.
