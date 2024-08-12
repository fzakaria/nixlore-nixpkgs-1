From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spyder python3.11.9 can't find spyder_kernels module
Date: Mon, 12 Aug 2024 07:22:58 +0000
Message-ID: <334077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334077
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening spyder, then console report `/nix/store/4rf5qybw37b4lh1g0xczlv14sqdbmnpm‑python3𔂭.11.9/bin/python3.11: Error while finding module specification for 'spyder_kernels.console' (ModuleNotFoundError: No module named 'spyder_kernels')`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install spyder from 24.05
3. Open spyder from start menu

### Expected behavior
Spyder's python should find spyder_kernels since it is in the spyder's [dependencies](https://github.com/NixOS/nixpkgs/blob/a781ff33ae258bbcfd4ed6e673860c3e923bf2cc/pkgs/development/python-modules/spyder/default.nix#L97) list.

### Additional context
I've tried to install spyder on nixos bootable iso using nix-env and still get same result.

### Notify maintainers
@gebner

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.20240717.c716603`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/sj9yrq21wbbfr5715hys3laa2qd6x471-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334077
