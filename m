From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run does not work on recent app images
Date: Sun, 02 Jun 2024 03:03:42 +0000
Message-ID: <316579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316579
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
appimage-run is supposed to be able to run appimages-in-general, but it fails on the [IceStudio](https://github.com/FPGAwars/icestudio) AppImage file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Pull AppImage file (icestudio-0.11-linux64.AppImage):
```sh
wget "https://github.com/FPGAwars/icestudio/releases/download/v0.11/icestudio-0.11-linux64.AppImage"
```
2. Attempt to run latest `appimage-run` against it:
```sh
nix run "github:nixos/nixpkgs#appimage-run" "./icestudio-0.11-linux64.AppImage"
```
3. The script says:
```
Not an AppImage file
```

### Expected behavior

Expected it to run IceStudio.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

Not sure who's in charge of this. @SuperSandro2000 or @l0b0, maybe?

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 23.11 (Tapir), 23.11.20240421.a5e4bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixPath`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316579
