From: "catleeball" <catleeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_testing_bcachefs
Date: Thu, 19 Oct 2023 00:33:53 +0000
Message-ID: <261936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261936
X-GitHub-Login: catleeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-shell -p linuxKernel.kernels.linux_testing_bcachefs &> build.log`
2. Build errors occur when trying to build `drivers/misc/cardreader/rts*`


### Build log

- https://gist.github.com/catleeball/34211c28ae81705f0fd987593aa3473d#file-build-log
- https://gist.github.com/catleeball/34211c28ae81705f0fd987593aa3473d#file-full-log


### Additional context

This same error occurs when building things like `nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel-no-zfs.nix`


### Notify maintainers

@davidak
@Madouura 
@PedroHLC 
@RaitoBezarius

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(cat): `"nixos-23.05-23.05, nixos-unstable"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Thank you! :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261936
