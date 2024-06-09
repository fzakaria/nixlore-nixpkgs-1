From: "VanDoge" <VanDoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcloud high data usage while idle
Date: Sun, 09 Jun 2024 09:31:55 +0000
Message-ID: <318494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318494
X-GitHub-Login: VanDoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
pcloud uses a lot of bandwidth while supposed to be idle

### Steps To Reproduce
Steps to reproduce the behavior:
1. install pclaud with patch https://discourse.nixos.org/t/pcloud-gives-segmentation-fault/31330/5?u=patryk27 mentioned in https://github.com/NixOS/nixpkgs/issues/226339
2. at least 2 rebuilds with it already installed

### Expected behavior
minimal background data usage

### Screenshots
https://imgur.com/DXLd9ud

### Additional context
it takes a while till the data usage ramps up
seams not to happen on other other distros.
i checked with fedora and opensuse using appimage 

### Notify maintainers

@Patryk27

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.1135.9b5328b7f761`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318494
