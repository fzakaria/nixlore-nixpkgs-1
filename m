From: "minionflo" <minionflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openscad-unstable
Date: Fri, 23 May 2025 00:55:54 +0000
Message-ID: <409975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409975
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

run `nix build nixpkgs#openscad-unstable`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298148294

### Relevant log output

```console
a bit long for here so here a pastebin: https://bin.minionflo.net/p/1oxUjh
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5-zen1, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-devpre20250505_dbdf7c7
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/luna/.config/nix/nix.conf:/nix/store/1nvfv541cqyvcliqbm2ppk0mq9lq35lr-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/1nvfv541cqyvcliqbm2ppk0mq9lq35lr-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/home/luna/.config/kdedefaults/nix/nix.conf:/nix/store/798w8paybhmw3k8ylg4dfqc51mm3nhki-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/1nvfv541cqyvcliqbm2ppk0mq9lq35lr-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/sx0nhyd9g6py5b6bf8irlzj33vhs9j3b-baloo-6.13.0/etc/xdg/nix/nix.conf:/home/luna/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/luna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/luna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/luna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1jlbk0sxg4giabvynj7i5wygsvqsp8vs-lix-2.93.0-devpre20250505_dbdf7c7/share`
 - nixpkgs: `not found`


### Notify maintainers

@pca006132 @7c6f434c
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
GitHub: https://github.com/NixOS/nixpkgs/issues/409975
