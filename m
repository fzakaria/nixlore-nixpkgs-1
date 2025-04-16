From: "waspoza" <waspoza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Couldn't satisfy dependency warnings during upgrade to the newest nixos-24.11 commit 26d499fc9f1d
Date: Wed, 16 Apr 2025 18:45:13 +0000
Message-ID: <399281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399281
X-GitHub-Login: waspoza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ending part of the upgrade to the nixos-24.11 commit [26d499fc9f1d](https://github.com/NixOS/nixpkgs/commit/26d499fc9f1d567283d5d56fcf367edd815dba1d):
```
initrd-linux> /etc/initrd-release -> /nix/store/b7whxhbms6bay28fv2cam7jbjl7w53jl-initrd-release
initrd-linux> /etc/kbd/keymaps -> /nix/store/18ipa5nm61giqh0k51rlrzj4wxbism3z-console-env/share/keymaps
initrd-linux> /etc/modprobe.d/debian.conf -> /nix/store/ai33ghs6d5d70rm1d4hq1khrwa7zfl70-kmod-debian-aliases.conf-30+20230601-2
initrd-linux> /etc/modprobe.d/nixos.conf -> /nix/store/yc6gmms49vag5mi10q7imvnaajjspfvj-etc-modprobe.d-nixos.conf
initrd-linux> /etc/modprobe.d/systemd.conf -> /nix/store/21z9i4yi42z608308jng11x3lyrslymy-systemd-256.10/lib/modprobe.d/systemd.conf
initrd-linux> /etc/modprobe.d/ubuntu.conf -> /nix/store/i6dfnfyln8likcs3vqg6ykbdlk4dz3dj-kmod-blacklist-31+20240202-2ubuntu8/modprobe.conf
initrd-linux> /etc/modules-load.d/nixos.conf -> /nix/store/1jn6hfff7yxhf679pw8ijlbmmrylls4n-initrd-nixos.conf
initrd-linux> /etc/os-release -> /nix/store/b7whxhbms6bay28fv2cam7jbjl7w53jl-initrd-release
initrd-linux> /etc/passwd -> /nix/store/c2b78i0miw6923a14vdj1k89399z0fx2-initrd-passwd
initrd-linux> /etc/shadow -> /nix/store/bwpd88c76g3ancpffwdxag5pb5wn353p-initrd-shadow
initrd-linux> /etc/shells -> /nix/store/v69wwspdns4dh0qbfny594lg2kiap2n2-initrd-shells
initrd-linux> /etc/sysctl.d/nixos.conf -> /nix/store/vnswk3n4agqdb0s5d734mbvyjgz8l70c-initrd-nixos.conf
initrd-linux> /etc/systemd/system -> /nix/store/hfy13p9p50gnink07hhrig4zd77d2q0x-initrd-units
initrd-linux> /etc/systemd/system.conf -> /nix/store/2rljh66v1d7bic9si95gdlf4w9ax2bbb-initrd-system.conf
initrd-linux> /etc/udev/rules.d -> /nix/store/593z18ybrr66gna5r3yzwrr05158c1v0-initrd-udev-rules
initrd-linux> /etc/vconsole.conf -> /nix/store/pr7rdi4ad81ck3mqsf7jx9c3yvlm37vi-vconsole.conf
initrd-linux> /init -> /nix/store/21z9i4yi42z608308jng11x3lyrslymy-systemd-256.10/lib/systemd/systemd
initrd-linux> /lib -> /nix/store/bz6w1a0ah6wvgbdipaia09idhni20js6-linux-6.6.87-modules-shrunk/lib
initrd-linux> /sbin -> /nix/store/zy639w15dfxh317vw66845cv9cg994sm-initrd-bin-env/sbin
initrd-linux> /tmp/.keep -> /nix/store/psqk0c4qbcmcirlkjjx7sp6lg9fvh129-initrd-.keep
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libnss_files.so.2"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/czlhi3r9b6ip4xyynwibfhm458ljwsir-gcc-13.3.0-libgcc/lib/libgcc_s.so.1"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libm.so.6"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libm.so.6"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libdl.so.2"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libpthread.so.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/librt.so.1"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/qwjjm4j652ck9izaid7bz63s4hd5bnha-libidn2-2.3.7/lib/libidn2.so.0.4.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libresolv.so.2"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/6pqgj71r0850b0cd95yxx0d52zax016i-libunistring-1.2/lib/libunistring.so.5.1.0"
boot.json> building '/nix/store/lkk7glg2ws15c12k2493bcw79i1an7vx-boot.json.drv'
nixos-system-duncan-24.11.20250412.26d499f> building '/nix/store/w9grqmgibhk8bp8cvg7pvs8wcv9bs48f-nixos-system-duncan-24.11.20250412.26d499f.drv'
```
I don't quite understand what this `Warning: Couldn't satisfy dependency libc.so.6 for` means, but looks quite worrisome to me. Despite of this system successfully builds and boots, so maybe it's not so bad after all.

BTW this system is sitting on top of ZFS, I read somewhere that may be the reason. Should I be worried?
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399281
