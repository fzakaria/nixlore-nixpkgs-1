From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gotosocial
Date: Sun, 13 Oct 2024 22:06:53 +0000
Message-ID: <348366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348366
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *gotosocial* with nixpkgs/master as of rn (https://github.com/NixOS/nixpkgs/commit/ae891b2c0934b8b0b75a31798b29001ad5af529d)

### Build log

```
gotosocial> Running phase: unpackPhase
gotosocial> unpacking source archive /nix/store/nz0h4xl085wjb0yb5ghc9bcx4j83h4dy-source
gotosocial> source root is source
gotosocial> Running phase: patchPhase
gotosocial> Running phase: updateAutotoolsGnuConfigScriptsPhase
gotosocial> Running phase: configurePhase
gotosocial> Running phase: buildPhase
gotosocial> Building subPackage ./cmd/gotosocial
gotosocial> # github.com/superseriousbusiness/gotosocial/cmd/gotosocial
gotosocial> link: codeberg.org/gruf/go-fastcopy: invalid reference to io.errInvalidWrite
```

### Notify maintainers

maintaner @blakesmith
recent changes by @asymmetric @jugendhacker

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.65d98cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - nixpkgs: `/nix/store/y4rmd9g036gmgz5xjiplw1zcbi16fqdr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348366
