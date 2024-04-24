From: "rotten777" <rotten777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snes9x-gtk
Date: Wed, 24 Apr 2024 21:14:24 +0000
Message-ID: <306639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306639
X-GitHub-Login: rotten777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. added  snes9x-gtk to config and performed rebuild

### Build log

[snes9x-gtk build log.txt](https://github.com/NixOS/nixpkgs/files/15100372/snes9x-gtk.build.log.txt)

### Additional context

Running on unstable if that makes a difference

### Notify maintainers

@KamilaBorowska 
@thiagokokada 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre615148.6143fc5eeb9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306639
