From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rambox is crashing on start
Date: Thu, 19 Oct 2023 07:28:53 +0000
Message-ID: <261988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261988
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

rambox crashes when started with

```
Gtk-Message: 09:25:01.159: Failed to load module "appmenu-gtk-module"
Widevine Content Decryption Module v4.10.2557.0 is ready to be used!
Error Command failed: ps awwxo pid,ppid
*** stack smashing detected ***: terminated
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `rambox`

### Expected behavior
The app to launch without problems

### Notify maintainers

@nazarewk

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4392.b5f8ec6be261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261988
