From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xone: enable xpad-noone by default
Date: Mon, 14 Apr 2025 15:56:37 +0000
Message-ID: <396794.rc2042448159@nixpkgs.nixlore.dev>
In-Reply-To: <396794.patch.ef059726f1c2@nixpkgs.nixlore.dev>
References: <396794@nixpkgs.nixlore.dev> <396794.patch.ef059726f1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396794#discussion_r2042448159
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
> @@ -21,6 +21,7 @@ in
>        extraModulePackages = with config.boot.kernelPackages; [ xone ];
>      };
>      hardware.firmware = [ pkgs.xow_dongle-firmware ];
> +    hardware.xpad-noone.enable = lib.mkDefault true;

Please add a release notes entry for this change
