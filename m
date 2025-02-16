From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `fluent-icon-theme`
Date: Sun, 16 Feb 2025 05:55:54 +0000
Message-ID: <382496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382496
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgs.fluent-icon-theme` on `nixos-unstable`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289974280

### Relevant log output

```console
Fluent-icon-theme> Running phase: fixupPhase
Fluent-icon-theme> Symlinking parent icon themes...
Fluent-icon-theme>   theme: Fluent-dark
Fluent-icon-theme>     parent: hicolor  -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
Fluent-icon-theme>   theme: Fluent-light
Fluent-icon-theme>     parent: hicolor  -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
Fluent-icon-theme>   theme: Fluent
Fluent-icon-theme>     parent: hicolor  -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
Fluent-icon-theme> checking for references to /build/ in /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25...
Fluent-icon-theme> patching script interpreter paths in /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/certificate-server.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-locked.svg
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-encrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-locked.svg
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-onedrive.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-cloud.svg
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/server-database.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/network-server-database.svg
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-decrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-unlocked.svg
Fluent-icon-theme> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/64/applets/preferences-system-tabbox.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/64/applets/preferences-system-windows-effect-flipswitch.svg
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`
```

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/382496
