From: "LennyLizowzskiy" <LennyLizowzskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foot: missing icon
Date: Fri, 08 Mar 2024 20:43:48 +0000
Message-ID: <294355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294355
X-GitHub-Login: LennyLizowzskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
foot (terminal emulator) is missing an application icon but it's present in the sources (https://codeberg.org/dnkl/foot/src/branch/master/icons/hicolor/scalable/apps/foot.svg)

### Expected behavior
Application has an icon instead of fallback Wayland logo

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/46971551/43d3cf3e-833d-4eb5-aea0-e7e6a7431086)
![image](https://github.com/NixOS/nixpkgs/assets/46971551/f91d9d65-0a59-45e0-a375-505e8c33b7e8)

### Additional context
Application icon is available at `{repo root}/icons/hicolors/.../apps/foot.png`

### Notify maintainers
@sternenseemann @abbe

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7-zen1, NixOS, 24.05 (Uakari), 24.05.20240306.9df3e30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gig8j85kj7ybjy3ksn6k3aich8j2k59y-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294355
