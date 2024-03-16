From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Light Theme not working properly
Date: Sat, 16 Mar 2024 22:04:40 +0000
Message-ID: <296513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296513
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gnome Light Theme not working properly

### Steps To Reproduce
Steps to reproduce the behavior:
1. Uncheck "Dark Style"
2. Gnome Extension Light Style is not turned on
3. gsettings set org.gnome.desktop.interface color-scheme 'prefer-light' should be applied
4. gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita' should be also applied

For example loupe has dark theme even is not turned on, is required to apply mentioned commands to fix this.
Also I think loupe shoulde also default image viewer in gnome build of nixos

![Screenshot from 2024-03-16 23-01-52](https://github.com/NixOS/nixpkgs/assets/23100970/0fffab0b-ce3e-4412-8102-4411d0979bc0)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[kamilcynk@nixos:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05pre596954.d691274a972b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296513
