From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 05:04:25 +0000
Message-ID: <404277.c2849922988@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2849922988
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a fastfetch dump, which includes my GPU (AMD Radeon RX 6700 XT)
```shell
$ fastfetch --logo none
crystal@seafoam
---------------
OS: NixOS 25.05 (Warbler) x86_64
Host: Z690 UD AX DDR4
Kernel: Linux 6.12.26
Uptime: 29 mins
Packages: 2241 (nix-system)
Shell: fish 4.0.2
Display (CD120FH): 1920x1080 @ 60 Hz in 12" [External]
Display (M27Q): 2560x1440 @ 170 Hz in 27" [External, HDR] *
DE: KDE Plasma
WM: KWin (Wayland)
WM Theme: Breeze
Theme: Breeze (Dark) [Qt], Breeze-Dark [GTK2], Breeze [GTK3/4]
Icons: Papirus-Dark [Qt], Papirus-Dark [GTK2/3/4]
Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
Cursor: breeze (24px)
Terminal: WezTerm 0-unstable-2025-02-23
Terminal Font: Lilex Nerd Font
CPU: 12th Gen Intel(R) Core(TM) i7-12700K (20) @ 5.00 GHz
GPU 1: AMD Radeon RX 6700 XT [Discrete]
GPU 2: Intel AlderLake-S GT1 @ 1.50 GHz [Integrated]
Memory: 3.48 GiB / 31.12 GiB (11%)
Swap: 0 B / 8.79 GiB (0%)
Disk (/): 233.25 GiB / 917.97 GiB (25%) - btrfs
Local IP (enp5s0): 192.168.0.129/24
Locale: en_GB.UTF-8
```

This so far has only happened with akregator, to my knowledge. I haven't seen anything like it for other KDE applications.
