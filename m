From: "samchouse" <samchouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wayfreeze-0-unstable-2024-09-20
Date: Wed, 30 Oct 2024 14:03:44 +0000
Message-ID: <352382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352382
X-GitHub-Login: samchouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *wayfreeze-0-unstable-2024-09-20*

### Build log

The actual build logs are fine, it's only once it checks checksums.
```
error: hash mismatch in fixed-output derivation '/nix/store/ij98a9lcjvxkcyr4fvvcn2bi99axl8zj-wayfreeze-0-unstable-2024-09-20-vendor.tar.gz.drv':
         specified: sha256-3OjZhWAgfmMZ0OGeRawk3KZpPqz1QCVkwsyGM+E7o88=
            got:    sha256-DOG/IMtHYjdzfPVyFDN20+VB4oEzdSle28F07DydETc=
error: 1 dependencies of derivation '/nix/store/vqxcsp5g4wv8s4imk5zlisnjy4srh4rj-wayfreeze-0-unstable-2024-09-20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rb0flnnw92rd7lx97f3wm13s6081qn5w-home-manager-path.drv' failed to build
```
### Additional context

I'm using the `nixos-unstable` channel.

### Notify maintainers

@purrpurrn @jappie3

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352382
