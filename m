From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Ansel] Missing entry in gnome app launcher
Date: Fri, 12 Jul 2024 23:40:41 +0000
Message-ID: <326676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326676
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ansel installs well, and can be launch from console with `ansel`… but it does not appear in Gnome’s application menu, nor it cannot be find in Gnome launcher search

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `ansel` to `systemPackages` from channel 24.05 or from unstable
2. try to launch it or to find it in applications menu

### Expected behavior
Like every other application (and Darktable), I expect to find Ansel in the application menu, launcher search, and so on

### Notify maintainers

@eclairevoyant 
@r-ryantm 
@jtojnar 
@OPNA2608 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2411.706eef542dec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326676
