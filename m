From: "Chere3" <Chere3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Whitesur-icon-theme
Date: Sat, 08 Feb 2025 05:07:00 +0000
Message-ID: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279
X-GitHub-Login: Chere3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build _whitesur-icon-theme_ on current nixpkgs-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

287065749

### Relevant log output

```console
[SRC] /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/apps/symbolic/multimedia-video-player-symbolic.svg
-@@-> /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/places/16/folder-video.svg
-@@-> /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/places/symbolic/folder-videos-symbolic.svg

[SRC] /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/apps/symbolic/preferences-desktop-sharing-symbolic.svg
-@@-> /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/emblems/symbolic/emblem-shared-symbolic.svg

Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
  theme: WhiteSur-dark
    parent: hicolor     -> /nix/store/bpp4dxp4hyff9c758hcvj55zy4kxd3s2-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      -> 
  theme: WhiteSur-light
    parent: hicolor     -> /nix/store/bpp4dxp4hyff9c758hcvj55zy4kxd3s2-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      -> 
  theme: WhiteSur
    parent: hicolor     -> /nix/store/bpp4dxp4hyff9c758hcvj55zy4kxd3s2-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      -> 
checking for references to /build/ in /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07...
patching script interpreter paths in /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07
ERROR: noBrokenSymlinks: the symlink /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/actions/32/folder.svg points to a missing target /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/places/32/folder.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/status/22/notification-display-brightness.svg points to a missing target /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur/status/22/display-brightness-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur-light/status/22/notification-display-brightness.svg points to a missing target /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur-light/status/22/display-brightness-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur-dark/actions/32/folder.svg points to a missing target /nix/store/yfsx3ffqbil626gb5ba1al21ric11405-Whitesur-icon-theme-2024-09-07/share/icons/WhiteSur-dark/places/32/folder.svg
ERROR: noBrokenSymlinks: found 4 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers


---
@Icy-Thought 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380279
