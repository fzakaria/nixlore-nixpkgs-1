From: "pamburus" <pamburus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iconpack-obsidian: update fails with broken symlink lock.svg
Date: Sat, 29 Mar 2025 08:40:36 +0000
Message-ID: <394218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394218
X-GitHub-Login: pamburus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Update fails if `iconpack-obsidian` package is added to the system packages.

### Steps to reproduce

* Use nixos 25.05 unstable channel
* Add `pkgs.iconpack-obsidian` to the `environment.systemPackages`
* Run `sudo nix-channel --update`
* Run `sudo nixos-rebuild switch --upgrade`

### Expected behaviour

Update succeeds

### Screenshots

_No response_

### Relevant log output

```console
Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
  theme: Obsidian-Amber-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Amber-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Amber
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Aqua-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Aqua-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Aqua
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Gray-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Gray-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Gray
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Green-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Green-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Green
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Indigo-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Indigo-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Indigo
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Light
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Mint-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Mint-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Mint
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Purple-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Purple-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Purple
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Red-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Red-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Red
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Sand-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Sand-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Sand
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-SemiLight
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Silver-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Silver-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Silver
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian-Teal-Light
    parent: Obsidian-Light      -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-Light
  theme: Obsidian-Teal-SemiLight
    parent: Obsidian-SemiLight  -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian-SemiLight
  theme: Obsidian-Teal
    parent: Obsidian    -> /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian
  theme: Obsidian
    parent: Ambiant-MATE        ->
    parent: Mint-X      -> /nix/store/9s1c1akjbl42br93n8rxiy1wkxq6qhff-mint-x-icons-1.7.2/share/icons/Mint-X
    parent: Faenza-Dark ->
    parent: KFaenza     ->
    parent: gnome       -> /nix/store/xns9fc7jhkkdwx3f8j8ps3n0fzmd4ysh-gnome-icon-theme-3.12.0/share/icons/gnome
    parent: hicolor     -> /nix/store/agsr8w4d1chh2fvfgfb15x8ksizfviqi-hicolor-icon-theme-0.18/share/icons/hicolor
shrinking RPATHs of ELF executables and libraries in /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15
checking for references to /build/ in /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15...
patching script interpreter paths in /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15
ERROR: noBrokenSymlinks: the symlink /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian/actions/96/lock.svg points to a missing target: /nix/store/60fxyn32kq64yqsw9lvl4m7iiw7zdjxr-iconpack-obsidian-4.15/share/icons/Obsidian/actions/96/system-lock-screen.svg
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
error: builder for '/nix/store/ac7yn1wrk1b6wsjryiqicpgdv7rikbgq-iconpack-obsidian-4.15.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/459f94rf95gv271rmjklbmhi2rv9dwvd-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p87bffzndcc1g393y9pa0s5r5pq6c5k4-nixos-system-nixos-25.05pre775060.5e5402ecbcb2.drv' failed to build
```

### Additional context

_No response_

### System metadata

⇒ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05beta742845.0aa475546ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394218
