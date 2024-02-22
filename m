From: "BlitDev" <BlitDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix says to add the wrong package name to the allowUnfreePredicate list
Date: Thu, 22 Feb 2024 06:46:52 +0000
Message-ID: <290576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290576
X-GitHub-Login: BlitDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
![image](https://github.com/NixOS/nixpkgs/assets/79034202/90ce9dca-35d8-40b1-aa67-dfd572bb217b)
Nix says to add "**steam-original-1.0.0.0.74**" to the **allowUnfreePredicate** list, but only "**steam-original**" actually works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add 
![image](https://github.com/NixOS/nixpkgs/assets/79034202/fafa91e4-0003-43ca-acee-cfc82f730479)
into config
2. Get an error while rebuilding the system.

### Expected behavior
Nix should say to add the package name **without version** to the **allowUnfreePredicate** list.

### Additional context
I'm using flakes.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5-gnu, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290576
