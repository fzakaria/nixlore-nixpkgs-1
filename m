From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Sat, 28 Oct 2023 13:21:33 +0000
Message-ID: <263132.rc1375253984@nixpkgs.nixlore.dev>
In-Reply-To: <263132.rc1370175285@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.rc1370175285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1375253984
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
> @@ -0,0 +1,23 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.bitcraze;
> +
> +in
> +{

Right, that makes sense. Feel feel free to mark as resolved.
