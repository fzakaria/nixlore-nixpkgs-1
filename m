From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 17:04:34 +0000
Message-ID: <353950.rc1854305434@nixpkgs.nixlore.dev>
In-Reply-To: <353950.rc1854219210@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.rc1854219210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854305434
X-GitHub-Login: ryan4yin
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

The formatting was done as per the `nixfmt-check` CI requirement. I agree that it has made my content updates more cumbersome, have reverted all the formatted content back to its original state.
