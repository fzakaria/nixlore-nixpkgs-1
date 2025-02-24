From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?eslint=5Fd:_Failed_to_start_daemon_=E2=80=93_Error:_Timed_out_w?= =?utf-8?q?aiting_for_config?=
Date: Mon, 24 Feb 2025 23:06:27 +0000
Message-ID: <384888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384888
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On launch, eslint_d tries to access `/nix/store/3xrl91990h9g0z69qi8vr3d3wyha30aa-eslint_d-14.3.0/lib/node_modules/eslint_d/node_modules/eslint/.eslint_d` to write its config, then fails and exits.

### Steps to reproduce

1. Execute `nix run nixpkgs#eslint_d`

### Expected behaviour

It should run

### Screenshots

![Image](https://github.com/user-attachments/assets/63b7802c-76eb-46d0-baa8-344dced57cf9)

### Relevant log output

```console
eslint_d:config Reading config from /nix/store/3xrl91990h9g0z69qi8vr3d3wyha30aa-eslint_d-14.3.0/lib/node_modules/eslint_d/node_modules/eslint/.eslint_d +0ms
  eslint_d:config Config not found +1ms
  eslint_d:launcher Launching daemon { daemon: '/nix/store/3xrl91990h9g0z69qi8vr3d3wyha30aa-eslint_d-14.3.0/lib/node_modules/eslint_d/lib/daemon.js', ppid: '0', idle: '15', base: '/nix/store/3xrl91990h9g0z69qi8vr3d3wyha30aa-eslint_d-14.3.0/lib/node_modules/eslint_d/node_modules/eslint', hash: '7nMaa27QpFCEAAAHnHyB1g==' } +0ms
eslint_d: Failed to start daemon – Error: Timed out waiting for config
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mat/.config/nix/nix.conf:/nix/store/75igxj51a2a0k3l3rkfqcl7ysd4p4ddw-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mat/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/mat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`



### Notify maintainers

@ehllie 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384888
