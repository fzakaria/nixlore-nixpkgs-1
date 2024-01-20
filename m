From: "Ryoschin" <Ryoschin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Studio not working in Vinegar?
Date: Sat, 20 Jan 2024 12:05:07 +0000
Message-ID: <282315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282315
X-GitHub-Login: Ryoschin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The "Studio" option is not working in Vinegar. The application does download, the application does launch. However, once it is open, the window is almost unusable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download vinegar from nixpkgs (unstable)
2. Run `vinegar studio` in the terminal
3. Enjoy the mess in front of your eyes...

### Expected behavior
So, instead of getting the usual Studio look, I see the username, question cicrle, notification bell, and "FILE" buttons (all of the mentioned buttons do work, so I AM able to click on them and get a popup, as well as use the options from there, as well as hover effects). Everything else looks like a badly margined css page. (Replaced the actual username with "username" in the picture below, might not be perfectly aligned, just to make no misconceptions, the button IS properly aligned in the original image!)

### Screenshots
![2024-01-20-130051_hyprshot](https://github.com/NixOS/nixpkgs/assets/126424816/1d5f1845-b5df-4a3d-9f34-8e3b28bf5745)

### Notify maintainers
@nyabinary

### Metadata
```console
[xceptional@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282315
