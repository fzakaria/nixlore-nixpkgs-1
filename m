From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino: Boards manager window is empty
Date: Wed, 04 Dec 2024 02:02:30 +0000
Message-ID: <361626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361626
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Can't show any popup windows, they appear completely white.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Start arduino: `arduino`
2. Tools -> Board -> Board Manager (not menu also appears in wrong spot)
3. Note board manager shows up completely empty.

## Expected behavior

Board manager window should not be empty.

## Screenshots

![image](https://github.com/user-attachments/assets/85f32b5c-d597-4b04-9c8c-558f58290907)

## Additional context

Suspect these are warnings only:
```
[nix-shell:~/tree/3rdparty/wiphone/PlatformIO/wiphone]$ arduino
/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: Can't link /lib/libncursesw.so.5 to libtinfo.so.5
/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so.0 is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so.0.0.0 is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_radeon.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so.0.0.0 is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_intel.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libVkLayer_INTEL_nullhw.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libVkLayer_MESA_overlay.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_nouveau.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_lvp.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so.0 is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_dzn.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_virtio.so is truncated

/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_intel_hasvk.so is truncated

Picked up JAVA_TOOL_OPTIONS:
```
(I get similar warnings from platformio also)

## Metadata
```console
[nix-shell:~/tree/3rdparty/wiphone/PlatformIO/wiphone]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241128.c71ad5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/bm4ga8rzxqcydd16i39admpjwc01x94a-source`
```
## Notify maintainers

@antono @auntie @robberer @bjornfor @bergey

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361626
