From: "mtroberts" <mtroberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: trackma-qt
Date: Sun, 29 Oct 2023 21:45:28 +0000
Message-ID: <264239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264239
X-GitHub-Login: mtroberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add trackma-qt to package list and nixos-rebuild switch after pulling latest updates nixpkgs.

### Build log

```
       … while evaluating attribute 'propagatedBuildInputs' of derivation 'trackma-0.8.6'

         at /nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source/pkgs/stdenv/generic/make-derivation.nix:354:7:

          353|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          354|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          355|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       error: pydbus-0.6.0 not supported for interpreter python3.11
```

### Additional context

May affect the other versions.

### Notify maintainers

@toyo-chi 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4jfc6vrkmq7z5pb651jh5b4kra5f1kwp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264239
