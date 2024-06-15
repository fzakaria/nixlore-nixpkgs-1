From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 09:32:31 +0000
Message-ID: <319865.rc1640954254@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1640879365@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1640879365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1640954254
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,40 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.amdgpu;
> +in {
> +  options.hardware.amdgpu = {
> +    legacySupport.enable = lib.mkEnableOption ''support for old AMD graphics cards, this uses
> +      `amdgpu` instead of `radeonsi` driver Southern Islands (SI) and Sea Islands (CIK) cards

Done.
