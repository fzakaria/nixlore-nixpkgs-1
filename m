From: "TaTsuuYa" <TaTsuuYa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroic protocol not working
Date: Mon, 11 Dec 2023 18:35:03 +0000
Message-ID: <273608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273608
X-GitHub-Login: TaTsuuYa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So basically when I try launching games from the Heroic launcher nothing happens. When I checked the .desktop file, `Exec` set to: `xdg-open heroic://launch/legendary/0a2d9f6403244d12969e11da6713137b`.
I tried running the command in the console I got:
```console
[tatsuuya@nixos:~]$ xdg-open heroic://launch/legendary/0a2d9f6403244d12969e11da6713137b
gio: heroic://launch/legendary/0a2d9f6403244d12969e11da6713137b: The specified location is not supported
```

Running `xdg-open heroic` gives:
```console
[tatsuuya@nixos:~]$ xdg-open heroic
gio: file:///home/tatsuuya/heroic: Error when getting information for file “/home/tatsuuya/heroic”: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Serch for the game
2. Click on it
3. Nothing happens

### Expected behavior
The game should launch normally.

### Additional context
```console
[tatsuuya@nixos:~]$ neofetch 
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖
          ▜███▙       ▜███▙  ▟███▛
           ▜███▙       ▜███▙▟███▛             tatsuuya@nixos 
            ▜███▙       ▜██████▛              -------------- 
     ▟█████████████████▙ ▜████▛     ▟▙        OS: NixOS 23.11.1209.933d7dc15509 (Tapir) x86_64 
    ▟███████████████████▙ ▜███▙    ▟██▙       Host: ASUSTeK COMPUTER INC. GU502LU 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Kernel: 6.1.64 
          ▟███▛             ▜██▛ ▟███▛        Uptime: 2 hours, 6 mins 
         ▟███▛               ▜▛ ▟███▛         Packages: 1502 (nix-system), 1854 (nix-user), 185 (nix-default) 
▟███████████▛                  ▟██████████▙   Shell: bash 5.2.15 
▜██████████▛                  ▟███████████▛   Resolution: 1920x1080 
      ▟███▛ ▟▙               ▟███▛            DE: GNOME 45.1 (Wayland) 
     ▟███▛ ▟██▙             ▟███▛             WM: Mutter 
    ▟███▛  ▜███▙           ▝▀▀▀▀              WM Theme: Adwaita 
    ▜██▛    ▜███▙ ▜██████████████████▛        Theme: Adwaita [GTK2/3] 
     ▜▛     ▟████▙ ▜████████████████▛         Icons: Adwaita [GTK2/3] 
           ▟██████▙       ▜███▙               Terminal: kgx 
          ▟███▛▜███▙       ▜███▙              CPU: Intel i7-10750H (12) @ 5.000GHz 
         ▟███▛  ▜███▙       ▜███▙             GPU: NVIDIA GeForce GTX 1660 Ti Mobile 
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘             GPU: Intel CometLake-H GT2 [UHD Graphics] 
                                              Memory: 5636MiB / 15789MiB
```

### Notify maintainers
@aidalgol

### Metadata

```console
[tatsuuya@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1209.933d7dc15509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273608
