From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway 1.10 segfault on start
Date: Mon, 04 Nov 2024 12:34:11 +0000
Message-ID: <353637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353637
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using swayfx for a long time on my NixOS box.
After sway-1.10 being installed on my system I decided to test/try it but I get a segfault  simply running it from vt1 like this:

/nix/store/sxx10mzbggh6fla1yc291jpyk2xcyl9s-sway-1.10/bin/sway

### Steps To Reproduce
Running the command from any vt produces this error:
```
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
Segmentation fault (`core' generado)
```
My video card is:

lspci  | grep VGA
03:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere [Radeon RX 470/480/570/570X/580/580X/590] (rev ef)

### Expected behavior

Get sway 1.10 up and running.

### Additional context

Sway 1.9 seems to work ok as does swayfx 0.4:
sway --version
swayfx version 0.4 (based on sway 1.9.0)

### Notify Maintainers
@primeos , @synthetica

### Metadata

 system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.05 (Uakari), 24.05.20241030.080166c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/home/acorbi/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353637
