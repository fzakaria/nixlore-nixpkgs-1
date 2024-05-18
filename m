From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_7zz_23.01_=E2=86=92_24.05?=
Date: Sat, 18 May 2024 10:01:31 +0000
Message-ID: <312625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312625
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: 7zz
- Latest released version: 24.05

- Current version on the unstable channel:23.01
- Current version on the stable/release channel:23.01
<!--

Regarding:

https://github.com/NixOS/nixpkgs/blob/9dd634b59ac5c170789c15c20b3b436ad36759e1/pkgs/tools/archivers/7zz/default.nix#L29

Replace
version = "23.01";
with
version = "24.05";

Current version of 7zz on my system:
```
⋉ which 7zz
/nix/store/xga5zgnb7km4f0baah9gkpxxin2vkyl6-7zz-23.01/bin/7zz

⋉ 7zz

7-Zip (z) 23.01 (x64) : Copyright (c) 1999-2023 Igor Pavlov : 2023-06-20
 64-bit locale=en_US.UTF-8 Threads:16 OPEN_MAX:1024, ASM

⋉ fastfetch
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             ulysses@ulysses-desktop
          ▜███▙       ▜███▙  ▟███▛             -----------------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 24.05.20240515.33d1e75 (Uakari) x86_64
            ▜███▙       ▜██████▛               Host: MS-7E12 (1.0)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.9.0
    ▟███████████████████▙ ▜███▙    ▟██▙        Uptime: 31 mins
           ▄▄▄▄▖           ▜███▙  ▟███▛        Packages: 3260 (nix-system), 170 (nix-user), 45 (nix-default), 10 (flatpak)
          ▟███▛             ▜██▛ ▟███▛         Shell: bash 5.2.26
         ▟███▛               ▜▛ ▟███▛          Display (G27QC): 2560x1440 @ 144Hz
▟███████████▛                  ▟██████████▙    DE: Cinnamon 6.0.4
▜██████████▛                  ▟███████████▛    WM: Muffin (X11)
      ▟███▛ ▟▙               ▟███▛             WM Theme: New-Minty (Mint-Y)
     ▟███▛ ▟██▙             ▟███▛              Theme: Mint-L-Dark [GTK2/3/4]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Icons: Numix-Circle-Light [GTK2/3/4]
    ▜██▛    ▜███▙ ▜██████████████████▛         Font: Ubuntu (10pt) [GTK2/3/4]
     ▜▛     ▟████▙ ▜████████████████▛          Cursor: XCursor-Pro-Light (24px)
           ▟██████▙       ▜███▙                Terminal: .gnome-terminal
          ▟███▛▜███▙       ▜███▙               CPU: AMD Ryzen 7 7800X3D (16) @ 5.05 GHz
         ▟███▛  ▜███▙       ▜███▙              GPU 1: AMD Raphael @ 2.20 GHz [Integrated]
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU 2: NVIDIA GeForce RTX 4070 [Discrete]
                                               Memory: 4.19 GiB / 61.99 GiB (7%)

```
-->
- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@anna328p
@eclairevoyant
@jk
@peterhoeg

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312625
