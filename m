From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma: unable to raise Activity Manager
Date: Mon, 07 Apr 2025 00:57:03 +0000
Message-ID: <396697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396697
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After updating to Plasma 6.3.4, the Show Activity Manager widget does nothing when clicked.  I can still switch activities with the keyboard shortcuts and the other activity-switching widgets (Activity Bar and Activity Pager).  It seems to be the Activity Manager itself that is broken, not the widget, because nothing happens when I select "Show Activity Manager" from the right-click menu on the Activity Bar widget.

### Steps to reproduce

1. Add the Show Activity Manager widget to a panel or desktop.
2. Click this widget.

Alternately,
1. Add the Activity Bar widget to a panel or desktop.
2. Right click the widget.
3. Select "Show Activity Manager" from the menu.

### Expected behaviour

The Activity Manager to appear.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Operating System: NixOS 25.05
KDE Plasma Version: 6.3.4
KDE Frameworks Version: 6.12.0
Qt Version: 6.8.2
Kernel Version: 6.12.21 (64-bit)
Graphics Platform: Wayland
Processors: 32 × AMD Ryzen 9 3950X 16-Core Processor
Memory: 125.7 GiB of RAM
Graphics Processor: NVIDIA GeForce RTX 3080
Manufacturer: Gigabyte Technology Co., Ltd.
Product Name: X570 GAMING X

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250405.42a1c96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aidan/.config/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/nix/store/xah0piww5g4izh7qybb5s5fhalc6y0fa-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/86m53r69hym0828673rm2dl6figiczzj-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/mp9bn73gmfk9m6wd1qfip9mjlc6yax5a-baloo-6.12.0/etc/xdg/nix/nix.conf:/nix/store/xah0piww5g4izh7qybb5s5fhalc6y0fa-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/86m53r69hym0828673rm2dl6figiczzj-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/mp9bn73gmfk9m6wd1qfip9mjlc6yax5a-baloo-6.12.0/etc/xdg/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aidan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aidan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aidan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jdx829n6z6cn7l7z4fbd1ymcslhikhd7-lix-2.92.0-pre20250118-0795280/share`
 - channels(root): `""`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@NixOS/qt-kde 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396697
