From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: documenso (noBrokenSymlinks)
Date: Sat, 08 Mar 2025 10:08:03 +0000
Message-ID: <388165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388165
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build nixpkgs#documenso`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290336532

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/pdf points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/pdf
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/features points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/features
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/ui points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/ui
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/lib points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/lib
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/prisma points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/prisma
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/signing points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/packages/signing
ERROR: noBrokenSymlinks: the symlink /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/node_modules/@documenso/web points to a missing target: /nix/store/1xmfys6v5w7yrpr0wy55ak71gb7fc41x-documenso-0.9/apps/web
ERROR: noBrokenSymlinks: found 7 dangling symlinks and 0 reflexive symlinks
```

### Additional context

I noticed this failure when trying to build packages that depend on `pnpm_9`, I'm not a user of this package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`


### Notify maintainers

@happysalada 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388165
