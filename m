From: "waltermin" <waltermin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rofi-wayland-unwrapped
Date: Wed, 04 Dec 2024 06:25:25 +0000
Message-ID: <361673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361673
X-GitHub-Login: waltermin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `/nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv`

## Build log

Build Log
```
$ nix-build /nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv
this derivation will be built:
  /nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv
building '/nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/9gsj18gzahwqj83abh58y4g5m411zhxz-source
source root is source
Running phase: patchPhase
applying patch /nix/store/kiq1hj5ph478incqkvvzxbn8ngl2mg9w-55425f72ff913eb72f5ba5f5d422b905d87577d0.patch
patching file source/wayland/display.c
Hunk #1 succeeded at 343 (offset -4 lines).
applying patch /nix/store/kiq1hj5ph478incqkvvzxbn8ngl2mg9w-55425f72ff913eb72f5ba5f5d422b905d87577d0.patch
patching file source/wayland/display.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file source/wayland/display.c.rej
error: builder for '/nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv' failed with exit code 1;
       last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9gsj18gzahwqj83abh58y4g5m411zhxz-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/kiq1hj5ph478incqkvvzxbn8ngl2mg9w-55425f72ff913eb72f5ba5f5d422b905d87577d0.patch
       > patching file source/wayland/display.c
       > Hunk #1 succeeded at 343 (offset -4 lines).
       > applying patch /nix/store/kiq1hj5ph478incqkvvzxbn8ngl2mg9w-55425f72ff913eb72f5ba5f5d422b905d87577d0.patch
       > patching file source/wayland/display.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file source/wayland/display.c.rej
       For full logs, run 'nix log /nix/store/br6s0wc3fls0qhd4yj2qgjf9ijly44wf-rofi-wayland-unwrapped-1.7.5+wayland3.drv'.
```
## Additional context

N/A

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.14, NixOS, 25.05 (Warbler), 25.05beta710087.23e89b7da85c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@bew

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361673
