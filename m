From: "f321x" <f321x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_gnome.gdm_46.0_=E2=86=92_46.2?=
Date: Mon, 03 Jun 2024 17:02:39 +0000
Message-ID: <316969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316969
X-GitHub-Login: f321x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: gnome.gdm
- Latest released version: 46.0

- Current version on the unstable channel: 46.0
- Current version on the stable/release channel: 46.0

- [ X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@bobby285271
@hedning
@jtojnar
@dasj19

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

## Gnome Release 46.2 changes:
Fixes very annoying bug for users with nvidia dGPU notebooks on gnome using external displays.
```
Version 46.2

- Block suspend when remote displays are active
- Support S0ix suspend when deciding if nvidia should use wayland
- Misc fixes
- Translation updates
```
Reports of the Bug:
https://discourse.nixos.org/t/dual-gpu-setup-nvidia-smi-shows-gnome-shell-and-doesnt-sleep/37681/8
https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/6221

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316969
