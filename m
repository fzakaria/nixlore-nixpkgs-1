From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp: tlp-stat does not include USB device info
Date: Wed, 09 Jul 2025 18:55:34 +0000
Message-ID: <423866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423866
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running `sudo tlp-stat` or `tlp-stat -u` should display the USB device information for the system but it does not.

See https://linrunner.de/tlp/settings/usb.html#usb-denylist.

### Steps to reproduce

1. Run `nix shell nixpkgs#tlp --command tlp-stat -u`
2. See it does not display USB device information

### Expected behaviour

All USB devices should be listed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/stel/.config/nix/nix.conf:/home/stel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/stel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/stel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/46y07b55mx7klhqw9sryjyz7jmc33z3i-lix-2.93.2/share`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

@abbradar @lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423866
