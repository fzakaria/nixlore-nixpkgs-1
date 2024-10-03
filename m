From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Espanso not working on Wayland with NVIDIA GPU
Date: Thu, 03 Oct 2024 19:20:40 +0000
Message-ID: <346221.c2392156482@nixpkgs.nixlore.dev>
In-Reply-To: <346221@nixpkgs.nixlore.dev>
References: <346221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346221#issuecomment-2392156482
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all the Wayland setups explicitly don't work well with nvidia

That's true. 😁 

Config like [this](https://github.com/pbek/nixcfg/blob/2e46e5d08271330f2518f6312a6023c0c48ed98c/flake.nix#L111-L123). 

```
OS: NixOS 24.11.20240929.06cf0e1 (Vicuna) x86_64
Host: B550M AORUS ELITE
Kernel: Linux 6.6.52
Uptime: 55 mins
Packages: 2169 (nix-system), 484 (nix-user)
Shell: fish 3.7.1
Display (SONY TV  *30): 3840x2160 @ 60 Hz in 75″ [External] *
Display (ASUS PB278): 2560x1440 @ 60 Hz in 27″ [External]
DE: KDE Plasma
WM: KWin (X11)
WM Theme: plastik
Theme: Breeze (Classic) [Qt], Breeze-Dark [GTK2/3]
Icons: breeze [Qt], breeze [GTK2/3/4]
Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
Cursor: breeze (24px)
Terminal: qc
CPU: AMD Ryzen 5 5600X (12) @ 3.70 GHz
GPU: NVIDIA GeForce RTX 2070 SUPER [Discrete]
Memory: 14.19 GiB / 62.70 GiB (23%)
Locale: en_US.UTF-8
```

The other system I tested was a Lenovo Thinkstation with an NVIDIA Quadro P400.
