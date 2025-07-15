From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gimp
Date: Tue, 15 Jul 2025 18:13:00 +0000
Message-ID: <425521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425521
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix shell nixpkgs/nixos-unstable#gimp

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix shell nixpkgs/nixos-unstable#gimp
error: builder for '/nix/store/990wvvd42ds30zgm6v87dyhn1swdpkp2-gimp-2.10.38.drv' failed with exit code 1;
       last 25 log lines:
       > libtoolize: putting auxiliary files in '.'.
       > libtoolize: copying file './ltmain.sh'
       > libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4macros'.
       > libtoolize: copying file 'm4macros/libtool.m4'
       > libtoolize: copying file 'm4macros/ltoptions.m4'
       > libtoolize: copying file 'm4macros/ltsugar.m4'
       > libtoolize: copying file 'm4macros/ltversion.m4'
       > libtoolize: copying file 'm4macros/lt~obsolete.m4'
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:12: warning: underquoted definition of AM_PATH_AALIB
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:12:   run info Automake 'Extending aclocal'
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:12:   or see https://www.gnu.org/software/automake/manual/automake.html#Extending-aclocal
       > configure.ac:661: warning: AM_NLS is m4_require'd but not m4_defun'd
       > /nix/store/9bfzc8wr2bxdjppmbvs4ry3kf92m6s7p-intltool-0.51.0/share/aclocal/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
       > configure.ac:661: the top level
       > configure.ac:661: warning: AM_NLS is m4_require'd but not m4_defun'd
       > /nix/store/9bfzc8wr2bxdjppmbvs4ry3kf92m6s7p-intltool-0.51.0/share/aclocal/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
       > configure.ac:661: the top level
       > autoreconf: running: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf --force
       > configure.ac:661: warning: AM_NLS is m4_require'd but not m4_defun'd
       > aclocal.m4:1033: IT_PROG_INTLTOOL is expanded from...
       > configure.ac:661: the top level
       > configure:22905: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/990wvvd42ds30zgm6v87dyhn1swdpkp2-gimp-2.10.38.drv
```

### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux
copying path '/nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425521
