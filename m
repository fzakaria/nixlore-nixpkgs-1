From: "r-ryantm" <r-ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libde265: 1.0.12 -> 1.0.14
Date: Tue, 21 Nov 2023 06:46:10 +0000
Message-ID: <268884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-43887 (and other security related issues).

https://github.com/strukturag/libde265/releases/tag/v1.0.13
https://github.com/strukturag/libde265/releases/tag/v1.0.14

meta.description for libde265 is: Open h.265 video codec implementation

meta.homepage for libde265 is: https://github.com/strukturag/libde265

###### Updates performed
- Version update

###### To inspect upstream changes

###### Impact

**Checks done** (click to expand)
---

- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- found 1.0.13 with grep in /nix/store/4ni0d1lkw5hnp0v6s2yrwh3izad6a7rw-libde265-1.0.13
- found 1.0.13 in filename of file in /nix/store/4ni0d1lkw5hnp0v6s2yrwh3izad6a7rw-libde265-1.0.13

---

**Rebuild report** (if merged into master) (click to expand)
```
1595 total rebuild path(s)

1595 package rebuild(s)

First fifty rebuilds by attrpath
ChowKick
Sylk
abiword
abracadabra
activitywatch
adapta-gtk-theme
adriconf
advi
ajour
alfaview
alfis
almanah
alsa-scarlett-gui
altair
amberol
anilibria-winmaclinux
anki
anytype
apache-directory-studio
apacheHttpdPackages.mod_tile
apacheHttpdPackages_2_4.mod_tile
apkleaks
apostrophe
appimage-run
appimage-run-tests
aravis
arc-theme
archi
arx-libertatis
asc-key-to-qr-code-gif
asciidoc-full
asciidoc-full-with-plugins
ashpd-demo
astroid
asymptote
audio-recorder
authenticator
authy
auto-multiple-choice
autokey
autotrace
avrdude
avrdudess
aw-qt
awesome
aws-workspaces
ayu-theme-gtk
bada-bib
badwolf
ballerburg
```
**Instructions to test this update** (click to expand)
---

Either **download from Cachix**:
```
nix-store -r /nix/store/4ni0d1lkw5hnp0v6s2yrwh3izad6a7rw-libde265-1.0.13 \
  --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
  --option trusted-public-keys '
  nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```
(The Cachix cache is only trusted for this store-path realization.)
For the Cachix download to work, your user must be in the `trusted-users` list or you can use `sudo` since root is effectively trusted.

Or, **build yourself**:
```
nix-build -A libde265 https://github.com/r-ryantm/nixpkgs/archive/b266c3ef7f85bae37bc9d6493f051dce24e6f984.tar.gz
```
Or:
```
nix build github:r-ryantm/nixpkgs/b266c3ef7f85bae37bc9d6493f051dce24e6f984#libde265
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
ls -la /nix/store/4ni0d1lkw5hnp0v6s2yrwh3izad6a7rw-libde265-1.0.13
ls -la /nix/store/4ni0d1lkw5hnp0v6s2yrwh3izad6a7rw-libde265-1.0.13/bin
```
---

### Pre-merge build results

NixPkgs review skipped

---

###### Maintainer pings

cc @gebner for [testing](https://github.com/ryantm/nixpkgs-update/blob/master/doc/nixpkgs-maintainer-faq.md#r-ryantm-opened-a-pr-for-my-package-what-do-i-do).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268884
base-commit: 69b4efbbbe65a6141750b20bd9bb8c68529661c0
