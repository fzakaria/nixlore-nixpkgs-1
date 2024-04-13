From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 07:48:49 +0000
Message-ID: <303764.rc1563844599@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1563844599
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,24 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.services.nixos-needsreboot;
> +in
> +{
> +  options = {
> +    services.nixos-needsreboot = {
> +      enable = lib.mkEnableOption "Determine if you need to reboot your NixOS machine";

```suggestion
      enable = lib.mkEnableOption "nixos-needsreboot, which determines if you need to reboot your NixOS machine";
```
