From: "thom-cameron" <thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire driver for "privacy" block doesn't work in i3status-rust
Date: Mon, 03 Jun 2024 10:06:15 +0000
Message-ID: <316863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316863
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The pipewire driver of the "privacy" block doesn't work in the nixpkgs version of i3status-rust because support isn't included when i3status-rust is compiled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install i3status-rust from nixpkgs
2. Configure it with the privacy block and pipewire driver
3. `Configuration error` is displayed

### Expected behavior
The privacy block displays pipewire devices that are in use.

### Additional context
This feature was added [recently](https://github.com/greshake/i3status-rust/issues/1973) but requires a compiler flag to enable.

### Notify maintainers

@backuitist
@globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
thom@nix-lat:~
> nix-shell -p nix-info --run "nix-info -m"                                                               
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240529.fafeae3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(thom): `""`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/pakwxp8v573nj1n5yj8sig3pnngkfa21-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316863
