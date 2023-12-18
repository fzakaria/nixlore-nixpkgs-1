From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-wireless-firmware, raspberrypi-firmware, linux-rpi: sync to Raspberry Pi OS Bookworm release
Date: Mon, 18 Dec 2023 11:51:11 +0000
Message-ID: <268280.rc1430029185@nixpkgs.nixlore.dev>
In-Reply-To: <268280.patch.80d54302f5bb@nixpkgs.nixlore.dev>
References: <268280@nixpkgs.nixlore.dev> <268280.patch.80d54302f5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268280#discussion_r1430029185
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
> @@ -2,8 +2,8 @@
>  
>  let
>    # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
> -  modDirVersion = "6.1.21";
> -  tag = "1.20230405";
> +  modDirVersion = "6.1.58";
> +  tag = "stable_20231030";

Unfortunately, `stable_20231123` is out now :/
