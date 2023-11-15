From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add option to boot from systemd-stub
Date: Wed, 15 Nov 2023 07:43:23 +0000
Message-ID: <265273.rc1393776653@nixpkgs.nixlore.dev>
In-Reply-To: <265273.rc1393384309@nixpkgs.nixlore.dev>
References: <265273@nixpkgs.nixlore.dev> <265273.rc1393384309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265273#discussion_r1393776653
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -7,13 +7,21 @@ let
>  
>    efi = config.boot.loader.efi;
>  
> +  systemdUkify = pkgs.systemdMinimal.override {

I'm not sure if I see how objcopy insert things like SBAT sections, did I miss something?
