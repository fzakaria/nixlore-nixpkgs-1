From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add webserver option with caddy
Date: Mon, 24 Feb 2025 17:31:40 +0000
Message-ID: <384565.rc1968105638@nixpkgs.nixlore.dev>
In-Reply-To: <384565.rc1968076577@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev> <384565.rc1968076577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565#discussion_r1968105638
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1,12 +1,17 @@
> -{ config, lib, pkgs, ... }:
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:

oh yes of course. just applied the usual habbit of executing `nixfmt`. I reverted the changes not related to my lines.
