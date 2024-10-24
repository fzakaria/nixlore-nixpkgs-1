From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure : valent
Date: Thu, 24 Oct 2024 16:47:30 +0000
Message-ID: <350971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350971
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgs.valent from unstable.

### Build log
```
error: builder for '/nix/store/i46aavqr8qr7jw3iwqcsjlb30l883pjm-valent-1.0.0.alpha.45.drv' failed with exit code 1;
       last 25 log lines:
       > Compiler for C supports link arguments -Wl,-z,now: YES
       > Checking for function "clock_gettime" : YES
       > Checking for function "localtime_r" : YES
       > Checking for function "sched_getcpu" : YES
       > Compiler for C supports arguments -fvisibility=hidden: YES
       > Configuring config.h using configuration
       > Library m found: YES
       > Found pkg-config: YES (/nix/store/mi7q9m86m3rkqmc0niyvfv25ji9fxxha-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency gio-2.0 found: YES 2.80.4
       > Run-time dependency gio-unix-2.0 found: YES 2.80.4
       > Run-time dependency gnutls found: YES 3.8.6
       > Run-time dependency json-glib-1.0 found: YES 1.8.0
       > Run-time dependency libpeas-2 found: YES 2.0.3
       > Run-time dependency sqlite3 found: YES 3.46.1
       > Dependency libportal-gtk4 found: NO. Found 0.8.1 but need: '<= 0.7.1' ; matched: '>= 0.6'
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency libportal-gtk4 found: NO (tried pkgconfig and cmake)
       > Dependency libportal found: NO. Found 0.8.1 but need: '<= 0.7.1' ; matched: '>= 0.6'
       > Run-time dependency libportal found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency libportal
       >
       > meson.build:205:18: ERROR: Automatic wrap-based subproject downloading is disabled
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/i46aavqr8qr7jw3iwqcsjlb30l883pjm-valent-1.0.0.alpha.45.drv'
```
### Additional context

I am using NixOS, unstable channel.

### Notify maintainers

cc @Aleksanaa
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350971
