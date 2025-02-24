From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add webserver option with caddy
Date: Mon, 24 Feb 2025 17:11:25 +0000
Message-ID: <384565.rc1968076577@nixpkgs.nixlore.dev>
In-Reply-To: <384565.patch.9088ba5b89aa@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev> <384565.patch.9088ba5b89aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565#discussion_r1968076577
X-GitHub-Login: ambroisie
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

Could you please make the formatting changes in a different commit to logic changes (as a general advice for future PRs)? It makes it easier to review.
