From: "Voidlighter" <Voidlighter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Wed, 02 Jul 2025 22:06:07 +0000
Message-ID: <418473.c3029447597@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3029447597
X-GitHub-Login: Voidlighter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this on a Dell Laptop using KDE Plasma.

Console at time of crash:
```
JavaScript warning: https://advise.sim.byu.edu/_nuxt/pages/index.js, line 741: unreachable code after return statement
JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
console.warn: "This Event is registered in System: [object KeyboardEvent]"
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Segmentation fault (core dumped)
```

System Info:
```
OS: NixOS 25.11 (Xantusia) x86_64
Host: XPS 13 9350
Kernel: Linux 6.12.34
Uptime: 1 day, 3 hours, 1 min
Packages: 1472 (nix-system), 804 (nix-user), 6 (flatpak)
Display (DELL P2415Q): 3840x2160 @ 60 Hz (as 1970x1108) in 24" [External]
Display (SHP144A): 3200x1800 @ 60 Hz (as 1731x974) in 13" [Built-in] *
DE: KDE Plasma
WM: KWin (Wayland)
WM Theme: Breeze
Theme: Breeze (Dark) [Qt]
Icons: Papirus-Dark [Qt], Papirus-Dark [GTK2/3/4]
Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
Cursor: breeze (24px)
CPU: Intel(R) Core(TM) i5-6200U (4) @ 2.80 GHz
GPU: Intel HD Graphics 520 @ 1.00 GHz [Integrated]
Memory: 5.10 GiB / 7.62 GiB (67%)
Swap: 1.27 GiB / 8.78 GiB (14%)
Disk (/): 97.47 GiB / 224.00 GiB (44%) - ext4
Locale: en_US.UTF-8
```
