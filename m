From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 16:22:58 +0000
Message-ID: <353950.rc1854219210@nixpkgs.nixlore.dev>
In-Reply-To: <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854219210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -1,18 +1,78 @@
> -{ config, pkgs, lib, ... }:
> -
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:

Please don't mix formatting with functional changes.
This only makes it harder to review and if we ever have to revert (and later reapply) the change, it's also gonna cause unnecessary merge conflicts.
