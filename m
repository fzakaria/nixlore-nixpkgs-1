From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 03:03:59 +0000
Message-ID: <262105.rc1418254074@nixpkgs.nixlore.dev>
In-Reply-To: <262105.patch.243f28ac34e2@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev> <262105.patch.243f28ac34e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#discussion_r1418254074
X-GitHub-Login: pbsds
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

```suggestion
    description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 and 5 bootloader EEPROMs";
```
