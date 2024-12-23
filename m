From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gconf-3.2.6 and ORBit2-2.14.19 after staging-next 2024-12-04 #361878
Date: Mon, 23 Dec 2024 16:54:24 +0000
Message-ID: <367694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367694
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build gconf or ORBit2 at nixpkgs/master

## Build log
```
       > configure: error:
       > Linking is badly borked on your system. Please ensure your library path is correct
```
Build Log
```
note: keeping build directory '/tmp/nix-build-ORBit2-2.14.19.drv-2/build'
error: builder for '/nix/store/ka9w94xg5f3zbk43n4gy287bh4hppr39-ORBit2-2.14.19.drv' failed with exit code 1;
       last 25 log lines:
       > checking for utime.h... yes
       > checking sys/utime.h usability... no
       > checking sys/utime.h presence... no
       > checking for sys/utime.h... no
       > checking linux/socket.h usability... yes
       > checking linux/socket.h presence... yes
       > checking for linux/socket.h... yes
       > checking sys/sockio.h usability... no
       > checking sys/sockio.h presence... no
       > checking for sys/sockio.h... no
       > checking for an ANSI C-conforming const... yes
       > checking for inline... inline
       > checking for size_t... yes
       > checking for vprintf... yes
       > checking for _doprnt... no
       > checking for socket... yes
       > checking for gethostbyname... yes
       > checking for sigaction... yes
       > checking for syslog... yes
       > checking whether byte ordering is bigendian... no
       > configure: error:
       > Linking is badly borked on your system. Please ensure your library path is correct
       > Check config.log for details - check near the end of the log above 'failed program was'
       > Alternatively ensure that your /etc/ld.so.conf (and/or LD_LIBRARY_PATH) includes the
       > prefix you're compiling on: '/nix/store/sbv3wwpa1nnzrcg87q6khqxc17y0nzsc-ORBit2-2.14.19'
       For full logs, run 'nix log /nix/store/ka9w94xg5f3zbk43n4gy287bh4hppr39-ORBit2-2.14.19.drv'.
error: 1 dependencies of derivation '/nix/store/097yb2s04a33n7n4pwrldykfy2c6k525-gconf-3.2.6.drv' failed to build
```
## Additional context

## Metadata

## Notify maintainers

@lovek323

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367694
