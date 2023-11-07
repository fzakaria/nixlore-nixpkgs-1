From: "DaveBuckingham" <DaveBuckingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce: wallpaper not set to ~/.background-image
Date: Tue, 07 Nov 2023 03:18:41 +0000
Message-ID: <265990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265990
X-GitHub-Login: DaveBuckingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The desktop wallpaper is not set to ~/.background-image in xfce4

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos with xfce
2. Create file ~/.background-image
3. sudo nixos-rebuild switch

### Expected behavior
I expect the desktop wallpaper to be set.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
It seems that feh no longer works to set the background in xfce?
It is possible to set the wallpaper with xfconf-query:
https://unix.stackexchange.com/questions/596070/how-to-change-wallpaper-on-xfce-from-terminal

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4527.60b9db998f71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265990
