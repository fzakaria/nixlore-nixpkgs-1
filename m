From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Sun, 14 Jan 2024 01:38:55 +0000
Message-ID: <279552.c1890817359@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-1890817359
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appeared to work for an overlay fs: however I still get errors.

```
[root@Raspi:~]# cp /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06 klipper-firmware-mcu -r

[root@Raspi:~]# mount --bind /root/klipper-firmware-mcu /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06

[root@Raspi:~]# klipper-flash-mcu 
make: Entering directory '/nix/store/22cs893bpkk4i5abmc476fqgsj3j66k6-source'
  Creating symbolic link /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06/board
  Building /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06/autoconf.h
  Compiling /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06/src/sched.o
make: arm-none-eabi-gcc: No such file or directory
make: *** [Makefile:64: /nix/store/7zmdy34zb0scifjj0yaqgq3l417z8b0a-klipper-firmware-mcu-unstable-2024-01-06/src/sched.o] Error 127
make: Leaving directory '/nix/store/22cs893bpkk4i5abmc476fqgsj3j66k6-source'
```
I now have more hope, I'll look into those errors.
