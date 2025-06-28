From: "lunananananananana" <lunananananananana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Sat, 28 Jun 2025 09:59:42 +0000
Message-ID: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730
X-GitHub-Login: lunananananananana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I updated my system to the latest nixos-unstable, and my dock (HP G4) won't connect anymore. Normally there are some messages in dmesg about the thunderbolt device, and then a bunch of messages about all the usb/pcie devices and monitors attached to it, but on 6.12.34 nothing shows up at all. I tried patching nixpkgs locally to revert commit e7bfb32 and with that it works, so it's clearly not some other userspace component

### Steps to reproduce

1. Install nixos-unstable on a device with thunderbolt (in my case a framework 16)
2. Plug in a thunderbolt dock
3. nothing happens

### Expected behaviour

the dock should work properly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/luna/.config/nix/nix.conf:/nix/store/rxx063c9d1y5pssrriqg0gs67gjw8wzg-kglobalacceld-6.4.1/etc/xdg/nix/nix.conf:/nix/store/rxx063c9d1y5pssrriqg0gs67gjw8wzg-kglobalacceld-6.4.1/etc/xdg/nix/nix.conf:/home/luna/.config/kdedefaults/nix/nix.conf:/nix/store/wa2j4cd5v5sm1xn8brn0a6dn9d4wb24b-plasma-workspace-6.4.1/etc/xdg/nix/nix.conf:/nix/store/rxx063c9d1y5pssrriqg0gs67gjw8wzg-kglobalacceld-6.4.1/etc/xdg/nix/nix.conf:/nix/store/6097lrn64s3hnwrgimagi91fdni582g7-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/luna/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/luna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/luna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/luna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/luna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5s0a2ga3nlhcqdscqcc0zyq02adpg580-lix-2.91.2/share`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/420730
