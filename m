From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastfetch
Date: Fri, 03 Nov 2023 08:19:09 +0000
Message-ID: <265178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265178
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fastfetch

### Build log
https://fars.ee/07r2

### Additional context

Add any other context about the problem here.

### Notify maintainers

@gerg-l @khaneliman @federicoschonborn

### Metadata
```console
flake on  master [✘»+⇡] took 47s ❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info
copying path '/nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info' from 'https://mirror.sjtu.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9-zen2, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265178
