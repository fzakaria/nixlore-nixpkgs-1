From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: dark background
Date: Sun, 16 Feb 2025 11:48:48 +0000
Message-ID: <382543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382543
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When you right-click on a channel or message, a dark background appears.

### Steps to reproduce

1. Use nixos-unstable
2. Installing telegram-desktop from the repository, version 5.10.7

### Expected behaviour

there should be no dark background

### Screenshots

![Image](https://github.com/user-attachments/assets/a37dedcb-eebe-43d3-bba0-3da2c9cb6868)

### Relevant log output

```console

```

### Additional context

```
❯ ff
OS - NixOS 25.05 (Warbler) x86_64
Kernel - Linux 6.13.2
Packages - 1318 (nix-system), 1262 (nix-user)
Terminal - alacritty [5800] [/home/yaroslav/.nix-profile/bin/alacritty]
Uptime - 11 mins
Display - 1080x1920 @ 72 Hz (as 607x1080) in 27" [External]
Display - 2560x1440 @ 165 Hz in 27" [External] *
CPU - AMD Ryzen 5 5600 (12) @ 4.47 GHz
GPU - AMD Radeon RX 5700 XT [Discrete]
Memory - 4.20 GiB / 15.55 GiB (27%)
```
I'm using gnome 47

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`

### Notify maintainers

@NickCao 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382543
