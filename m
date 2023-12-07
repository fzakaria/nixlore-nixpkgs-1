From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 08:04:45 +0000
Message-ID: <262105.rc1418532875@nixpkgs.nixlore.dev>
In-Reply-To: <262105.rc1418254074@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev> <262105.rc1418254074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#discussion_r1418532875
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -51,9 +51,9 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 EEPROMs";
> -    homepage = "https://www.raspberrypi.org/documentation/hardware/raspberrypi/booteeprom.md";
> +    description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 and Raspberry Pi 5 bootloader EEPROMs";

I just copied the text from https://github.com/raspberrypi/rpi-eeprom under "About" and added "closed sourced". Do you still think this change should be done? I'm fine with either way, I just liked the consistency with the official description.
