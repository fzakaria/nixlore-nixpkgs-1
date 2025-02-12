From: "andrewmartin5" <andrewmartin5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tela-icon-theme
Date: Wed, 12 Feb 2025 18:57:14 +0000
Message-ID: <381521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381521
X-GitHub-Login: andrewmartin5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

set `gtk.icontheme.package = pkgs.tela-icon-theme;` and rebuild with the latest version of nixpkgs-unstable.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289369169

### Relevant log output

```console
Results in failed "broken symlink" checks during build: 
`> ERROR: noBrokenSymlinks: the symlink /nix/store/wy7lkn949m2by3pxym743m5vnyk17mdr-tela-icon-theme-2024-09-04/share/icons/Tela-grey/scalable/apps/kerry.svg points to a missing target /nix/store/wy7lkn949m2by3pxym743m5vnyk17mdr-tela-icon-theme-2024-09-04/share/icons/Tela-grey/scalable/apps/search.svg`

Log ends with the line:
`ERROR: noBrokenSymlinks: found 180 dangling symlinks and 0 reflexive symlinks`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@figsoda 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381521
