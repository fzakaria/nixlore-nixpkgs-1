From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `perlPackages.ImageMagick` - version/test mismatch with main `imagemagick` package
Date: Tue, 07 Jan 2025 17:05:12 +0000
Message-ID: <371857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371857
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build nixpkgs\#perlPackages.ImageMagick`

## Build log

https://github.com/Rhys-T/nur-packages/actions/runs/12644772369/job/35232872439#step:9:1549

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9l45r21h9zcyfpqpal7qs4h4n4c6x9i6-Image-Magick-7.1.1-20.tar.gz
source root is Image-Magick-7.1.1
setting SOURCE_DATE_EPOCH to timestamp 1696849342 of file Image-Magick-7.1.1/META.json
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching ./demo/tree.pl...
patching ./demo/piddle.pl...
patching ./demo/steganography.pl...
patching ./demo/pixel-fx.pl...
patching ./demo/shapes.pl...
patching ./demo/shadow-text.pl...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./demo/compose-specials.pl...
patching ./demo/annotate.pl...
patching ./demo/button.pl...
patching ./demo/composite.pl...
patching ./demo/settings.pl...
patching ./demo/demo.pl...
patching ./demo/single-pixels.pl...
patching ./demo/lsys.pl...
patching ./demo/annotate_words.pl...
patching ./check.sh.in...
patching ./t/composite.t...
patching ./t/cgm/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/mpeg/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/setattribute.t...
patching ./t/openjp2/read.t...
patching ./t/wmf/read.t...
patching ./t/xfig/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/blob.t...
patching ./t/hdf/write.t...
patching ./t/hdf/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/getattribute.t...
patching ./t/jbig/write.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/jbig/read.t...
patching ./t/fpx/write.t...
patching ./t/fpx/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/write.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/zlib/write.t...
patching ./t/zlib/read.t...
patching ./t/hpgl/read.t...
patching ./t/png/write-16.t...
patching ./t/png/write.t...
patching ./t/png/read-16.t...
patching ./t/png/read.t...
patching ./t/montage.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/ps/write.t...
patching ./t/ps/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/ttf/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/x11/write.t...
patching ./t/x11/read.t...
/nix/store/x4255s9h2x6wzj0p4vp8p9d7z62i51y5-builder.sh: line 18: warning: command substitution: ignored null byte in input
patching ./t/jpeg/write.t...
patching ./t/jpeg/read.t...
patching ./t/jng/write.t...
patching ./t/jng/read.t...
patching ./t/bzlib/write.t...
patching ./t/bzlib/read.t...
patching ./t/filter.t...
patching ./t/read.t...
patching ./t/rad/write.t...
patching ./t/rad/read.t...
patching ./t/tiff/write.t...
patching ./t/tiff/read.t...
patching ./t/ping.t...
patching ./check.sh...
patching ./check...
Warning (mostly harmless): No library found for -lMagickCore-7.Q16HDRI
Warning (mostly harmless): No library found for -lm
Generating a Unix-style Makefile
Writing Makefile for Image::Magick
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/bash
cp Magick.pm blib/lib/Image/Magick.pm
AutoSplitting blib/lib/Image/Magick.pm (blib/lib/auto/Image/Magick)
Running Mkbootstrap for Magick ()
chmod 644 "Magick.bs"
"/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Magick.bs blib/arch/auto/Image/Magick/Magick.bs 644
"/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/bin/perl" "/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/xsubpp"  -typemap '/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-20.drv-0/Image-Magick-7.1.1/typemap'  Magick.xs > Magick.xsc
mv Magick.xsc Magick.c
cc -c  -I/nix/store/9wbim3jp1hip0cgs0hk41v0fbqy28n81-imagemagick-7.1.1-43-dev/include/ImageMagick -fno-common -DPERL_DARWIN -mmacosx-version-min=11.3 -DNO_THREAD_SAFE_QUERYLOCALE -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -I/usr/include/freetype2 -g -O2 -Wall -pthread -DMAGICKCORE_HDRI_ENABLE=1 -DMAGICKCORE_QUANTUM_DEPTH=16 -Wno-error=implicit-function-declaration -O3   -DVERSION=\"7.1.1\" -DXS_VERSION=\"7.1.1\"  "-I/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/lib/perl5/5.40.0/darwin-thread-multi-2level/CORE"  -D_LARGE_FILES=1 -DHAVE_CONFIG_H Magick.c
rm -f blib/arch/auto/Image/Magick/Magick.bundle
cc  -L/usr/local/lib -lMagickCore-7.Q16HDRI  -mmacosx-version-min=11.3 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong   Magick.o  -o blib/arch/auto/Image/Magick/Magick.bundle  \
      \
  
chmod 755 blib/arch/auto/Image/Magick/Magick.bundle
Manifying 1 pod document
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/bash VERBOSE=y test
"/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Magick.bs blib/arch/auto/Image/Magick/Magick.bs 644
PERL_DL_NONLAZY=1 "/nix/store/slbc1c007g4mvdljsf32bgf6qw5aq6ks-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/blob.t .......... ok   
t/composite.t ..... ok     
t/filter.t ........ ok     
t/getattribute.t .. ok     
t/montage.t ....... Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
t/montage.t ....... ok     
t/ping.t .......... ok   
t/read.t .......... 10/47 Readimage (input.pict): Exception 425: unable to uncompress image `input.pict' @ error/pict.c/ReadPICTImage/1267 at t/subroutines.pl line 317.
t/read.t .......... Failed 1/47 subtests 
t/setattribute.t .. ok     
t/write.t ......... Failed 1/32 subtests 

Test Summary Report
-------------------
t/read.t        (Wstat: 0 Tests: 47 Failed: 1)
  Failed test:  26
t/write.t       (Wstat: 0 Tests: 32 Failed: 1)
  Failed test:  15
Files=9, Tests=273,  2 wallclock secs ( 0.06 usr  0.01 sys +  1.17 cusr  0.36 csys =  1.60 CPU)
Result: FAIL
Failed 2/9 test programs. 2/273 subtests failed.
make: *** [Makefile:1043: test_dynamic] Error 255
```
## Additional context

Happens on both macOS and Linux.

The main `imagemagick` package was recently updated to 7.1.1-43, which [fixed](https://github.com/ImageMagick/ImageMagick/pull/7840) a [bug](https://github.com/ImageMagick/ImageMagick/issues/7837) related to classic Macintosh PICT files, and updated the PerlMagick test file `PerlMagick/t/input.pict` to match. Since Nixpkgs currently still tries to build PerlMagick 7.1.1-20, it tries to use the old test file with the new ImageMagick and gets an ``unable to uncompress image `input.pict'`` error during `checkPhase`. Unfortunately, it looks like PerlMagick in JCRISTY's CPAN directory is still only up to 7.1.1-28, so it's not as simple as just bumping the version.

## Metadata

Local system:
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Note that I was using the current Nixpkgs flake rather than the channel. I originally ran into the issue on GitHub Actions, on both [Ubuntu](https://github.com/Rhys-T/nur-packages/actions/runs/12644772369/job/35232872439#step:9:1549) and [macOS](https://github.com/Rhys-T/nur-packages/actions/runs/12644772369/job/35232875906#step:9:2039) runners. Let me know if you need me to get `nix-info -m` from them.

## Notify maintainers

`perlPackages.ImageMagick`: None listed. Most recently edited by @dotlambda in 00d3481c14778.
`imagemagick`: @dotlambda @rhendric @bloxx12

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371857
