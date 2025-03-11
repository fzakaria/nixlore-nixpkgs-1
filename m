From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: rEFInd is not shown
Date: Tue, 11 Mar 2025 19:24:14 +0000
Message-ID: <389050.c2715468338@nixpkgs.nixlore.dev>
In-Reply-To: <389050@nixpkgs.nixlore.dev>
References: <389050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389050#issuecomment-2715468338
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Screenshots
![Image](https://github.com/user-attachments/assets/6bc0b758-616f-4b03-ab85-ddab955657a1)

![Image](https://github.com/user-attachments/assets/9cff1ee1-1f5a-4ae3-88b5-6f70fe69be19)

These are two different usb sticks, one was flashed on windows using rufus and other was flashed using `sudo dd if=nixos-gnome-24.11.715262.6af28b834dac-x86_64-linux.iso of=/dev/sda oflag=sync bs=8M`

These are the contents of both flash drives
```
~ ❯ l not-working
Permissions Size User Date Modified Name
.r--r--r--  2.0k root  1 Jan  1980   .boot.cat
dr-xr-xr-x     - root  1 Jan  1980   boot
dr-xr-xr-x     - root  1 Jan  1980   EFI
dr-xr-xr-x     - root  1 Jan  1980   isolinux
.r--r--r--  2.5G root  1 Jan  1980   nix-store.squashfs
.r--r--r--    25 root  1 Jan  1980   version.txt
~ ❯ l working
Permissions Size User Date Modified Name
.rwxr-xr-x  2.0k root  5 Mar 23:55   .boot.cat
drwxr-xr-x     - root  5 Mar 23:55   [BOOT]
.rwxr-xr-x   34k root  6 Mar 00:06   autorun.ico
.rwxr-xr-x   254 root  6 Mar 00:06   autorun.inf
drwxr-xr-x     - root  5 Mar 23:55   boot
drwxr-xr-x     - root  5 Mar 23:55   EFI
drwxr-xr-x     - root  5 Mar 23:56   isolinux
.r-xr-xr-x   69k root  5 Mar 23:55   ldlinux.sys
.rwxr-xr-x  2.5G root  6 Mar 00:06   nix-store.squashfs
.rwxr-xr-x    94 root  6 Mar 00:06   syslinux.cfg
drwxr-xr-x     - root  5 Mar 23:55   'System Volume Information'
.rwxr-xr-x    25 root  6 Mar 00:06   version.txt
```
