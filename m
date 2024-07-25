From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Thu, 25 Jul 2024 21:46:57 +0000
Message-ID: <284135.rc1692174054@nixpkgs.nixlore.dev>
In-Reply-To: <284135.rc1685431400@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.rc1685431400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1692174054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -313,6 +318,15 @@ in {
>        '';
>      };
>  
> +    bootCounting = {
> +      enable = mkEnableOption (lib.mdDoc "automatic boot assessment");
> +      trials = mkOption {

Done in https://github.com/NixOS/nixpkgs/pull/330017
