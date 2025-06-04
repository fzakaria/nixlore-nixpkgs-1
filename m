From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpi-imager: certificate error
Date: Wed, 04 Jun 2025 19:23:18 +0000
Message-ID: <414024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414024
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

RPi Imager fails to download images with a certificate error

![Image](https://github.com/user-attachments/assets/f2f803b6-1295-4331-973e-a8d96b74c6d5)

### Steps to reproduce

just use rpi-imager

### Expected behaviour

not that

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Doesn’t occur with RPi imager from Flathub

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anselmschueler/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anselmschueler/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/anselmschueler/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/anselmschueler/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anselmschueler/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/fycsc1q7gz9v0yh59l2dcb0l516qlzfp-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/05pfcid57kviaqpr4i57ydwmdvgdigxz-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`



### Notify maintainers

@ymarkus
@anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414024
