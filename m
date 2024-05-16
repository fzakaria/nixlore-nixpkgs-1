From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webcord-vencord: Hang and segmentation fault on startup.
Date: Thu, 16 May 2024 13:33:34 +0000
Message-ID: <312208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312208
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Under Wayland on Hyprland, trying to launch Webcord results in a frozen window and then a crash on startup. It doesn't matter if I launch using Ozone flags ```--enable-features=UseOzonePlatform --ozone-platform=wayland``` or not.

Vanilla Discord package launches without issue. I did not test if Webcord launches under Xorg.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use launcher or shell to launch Webcord
2. Watch it crash instead of starting properly.

### Expected behavior
Webcord launches and works fine. 

### Additional context
I am using Hyprland's upstream flake. However, I don't see why that might be relevant, but it might be worth mentioning. 

### Notify maintainers

@FlafyDev
@NotAShelf 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240515.b3fcfcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3a8654qh4l49ssnzkwmf9iffyks8v7i3-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312208
