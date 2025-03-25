From: "3737373737373737" <3737373737373737@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Tue, 25 Mar 2025 08:05:53 +0000
Message-ID: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003
X-GitHub-Login: 3737373737373737
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Steam has been crashing on launch for 3-6 weeks. It started after updating to a new Nvidia version (I'm not sure which and both stable & unstable cause this issue at the moment) a few weeks back. The Steam flatpak package still works. 

### Steps to reproduce

Launch Steam with the proprietary Nvidia drivers. 

### Expected behaviour

Steam client opens. 

### Screenshots

_No response_

### Relevant log output

```console
[2025-03-24 20:38:08] Client version: no bootstrapper found
[2025-03-24 20:38:08] Running query: 1 - GpuTopology
[2025-03-24 20:38:08] CVulkanTopology: failed create vulkan instance: -9
[2025-03-24 20:38:08] CVulkanTopology: failed to create vulkan instance
[2025-03-24 20:38:08] Failed to query vulkan gpu topology
[2025-03-24 20:38:08] Response: 
[2025-03-24 20:38:08] Exit code: -2
```

### Additional context

[bootstrap_log.txt ](https://bin.disroot.org/?f45dbe88c8f49b30#CNfjgLmzcg7qjXLCqn27WJUKdc4s1rdrViqECMysq515)
[console-linux.txt](https://bin.disroot.org/?79dda86d2cabb923#DB9SRuMNB398hrammY6tSjTWDMZqNp7FjyRiCrZdt34Q)


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lx/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lx/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5la1bc3l0km05vskjajr992569i7fvxk-lix-2.91.1/share`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@jagajaga 
@Atemu 
@mkg20001 
@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393003
