From: "pfassina" <pfassina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.patool
Date: Sun, 29 Dec 2024 02:20:19 +0000
Message-ID: <367772.c2564588478@nixpkgs.nixlore.dev>
In-Reply-To: <367772@nixpkgs.nixlore.dev>
References: <367772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367772#issuecomment-2564588478
X-GitHub-Login: pfassina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here:

```
nix on  master [⇡] 
➜ fastfetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             OS: NixOS 25.05.20241219.d70bd19 (Warbler) x86_64
          ▜███▙       ▜███▙  ▟███▛             Kernel: Linux 6.12.2-zen1
           ▜███▙       ▜███▙▟███▛              Bios (UEFI): 3.06 (5.35)
            ▜███▙       ▜██████▛               Uptime: 4 days, 9 hours, 1 min
     ▟█████████████████▙ ▜████▛     ▟▙
    ▟███████████████████▙ ▜███▙    ▟██▙        CPU: AMD Ryzen 7 7800X3D (16) @ 5.05 GHz
           ▄▄▄▄▖           ▜███▙  ▟███▛        GPU 1: AMD Radeon RX 7900 XT [Discrete]
          ▟███▛             ▜██▛ ▟███▛         GPU 2: AMD Raphael [Integrated]
         ▟███▛               ▜▛ ▟███▛          Memory: 4.96 GiB / 30.44 GiB (16%)
▟███████████▛                  ▟██████████▙    Disk (/): 294.85 GiB / 882.32 GiB (33%) - ext4
▜██████████▛                  ▟███████████▛    Swap: 1.25 MiB / 33.53 GiB (0%)
      ▟███▛ ▟▙               ▟███▛             Display (DELL U3223QE): 3840x2160 @ 60 Hz in 32" [External]
     ▟███▛ ▟██▙             ▟███▛
    ▟███▛  ▜███▙           ▝▀▀▀▀               WM: Hyprland (Wayland)
    ▜██▛    ▜███▙ ▜██████████████████▛         Shell: nushell 0.100.0
     ▜▛     ▟████▙ ▜████████████████▛          Packages: 1543 (nix-system), 1561 (nix-user)
           ▟██████▙       ▜███▙
          ▟███▛▜███▙       ▜███▙                                       
         ▟███▛  ▜███▙       ▜███▙                                      
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘
```
