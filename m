From: "theRoboxx" <theRoboxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrfs-assistant: Could not load the Qt platform plugin
Date: Fri, 27 Jun 2025 11:11:59 +0000
Message-ID: <420500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420500
X-GitHub-Login: theRoboxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I can't launch btrfs-assistant v0.22 in hyprland 0.49.0 and get the following error message:
```
$ sudo QT_QPA_PLATFORM=wayland btrfs-assistant
DISPLAY / WAYLAND_DISPLAY variable is set, launching in GUI mode
Failed to create wl_display (No such file or directory)
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.

/home/tom/.nix-profile/bin/btrfs-assistant: line 46: 23010 Aborted                 (core dumped) /nix/store/n2n9ijgxwpdvn7mbgl3zcnrwanms86hp-btrfs-assistant-2.2/bin/btrfs-assistant-bin ${params}

```

### Steps to reproduce

`sudo QT_QPA_PLATFORM=wayland btrfs-assistant` under hyprland 0.49.0

### Expected behaviour

application should launch and dispaly a gui

### Screenshots

_No response_

### Relevant log output

```console
DISPLAY / WAYLAND_DISPLAY variable is set, launching in GUI mode
Failed to create wl_display (No such file or directory)
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.

/home/tom/.nix-profile/bin/btrfs-assistant: line 46: 23010 Aborted                 (core dumped) /nix/store/n2n9ijgxwpdvn7mbgl3zcnrwanms86hp-btrfs-assistant-2.2/bin/btrfs-assistant-bin ${params}
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@khaneliman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420500
