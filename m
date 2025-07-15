From: "christo-auer" <christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scanmem
Date: Tue, 15 Jul 2025 16:22:55 +0000
Message-ID: <425430.c3074325116@nixpkgs.nixlore.dev>
In-Reply-To: <425430@nixpkgs.nixlore.dev>
References: <425430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425430#issuecomment-3074325116
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gimp also fails due to this

```
gimp> configure:22905: error: possibly undefined macro: AM_NLS
gimp>       If this token and others are legitimate, please use m4_pattern_allow.
gimp>       See the Autoconf documentation.
gimp> autoreconf: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf fail
error: builder for '/nix/store/990wvvd42ds30zgm6v87dyhn1swdpkp2-gimp-2.10.38.drv' failed with
       last 25 log lines:
       > libtoolize: putting auxiliary files in '.'.
       > libtoolize: copying file './ltmain.sh'
       > libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4macros'.
       > libtoolize: copying file 'm4macros/libtool.m4'
       > libtoolize: copying file 'm4macros/ltoptions.m4'
       > libtoolize: copying file 'm4macros/ltsugar.m4'
       > libtoolize: copying file 'm4macros/ltversion.m4'
       > libtoolize: copying file 'm4macros/lt~obsolete.m4'
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:
       > /nix/store/sr3g8jh9jy71ix1v3fgsq455jdxi73hv-aalib-1.4rc5-dev/share/aclocal/aalib.m4:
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
```
