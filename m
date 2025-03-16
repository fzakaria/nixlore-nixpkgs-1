From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xpad-noone: init
Date: Sun, 16 Mar 2025 19:48:21 +0000
Message-ID: <389752.rc1997693367@nixpkgs.nixlore.dev>
In-Reply-To: <389752.rc1996712897@nixpkgs.nixlore.dev>
References: <389752@nixpkgs.nixlore.dev> <389752.rc1996712897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389752#discussion_r1997693367
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
> @@ -21,6 +21,7 @@ in
>        extraModulePackages = with config.boot.kernelPackages; [ xone ];
>      };
>      hardware.firmware = [ pkgs.xow_dongle-firmware ];
> +    hardware.xpad-noone.enable = lib.mkDefault true;

Since xpad-noone was mentioned in the PR of xone's init, I added it. I hope it won't bring any unexpected side effects.
