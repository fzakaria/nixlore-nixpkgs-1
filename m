From: "Corristo" <Corristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: screen when cross-compiling x86_64-linux -> aarch64-linux
Date: Sun, 05 Jan 2025 20:17:51 +0000
Message-ID: <371238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371238
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

`nix build github:NixOS/nixpkgs/e4f449ab51a283676d3b520c3dbaa3eafa5025b4#pkgsCross.aarch64-multiplatform.screen`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1201smqcimk40xbk189pmwgd3yhap4lv-screen-4.9.1.tar.gz
source root is screen-4.9.1
setting SOURCE_DATE_EPOCH to timestamp 1692145856 of file screen-4.9.1/install-sh
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoconf --force
configure.ac:10: warning: The macro 'AC_CONFIG_HEADER' is obsolete.
configure.ac:10: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:10: the top level
configure.ac:39: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:39: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:39: the top level
configure.ac:47: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.ac:47: You should run autoupdate.
./lib/autoconf/c.m4:1676: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.ac:47: the top level
configure.ac:48: warning: The macro 'AC_ISC_POSIX' is obsolete.
configure.ac:48: You should run autoupdate.
./lib/autoconf/specific.m4:732: AC_ISC_POSIX is expanded from...
configure.ac:48: the top level
configure.ac:49: warning: AC_LINK_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
./lib/autoconf/specific.m4:541: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:49: the top level
configure.ac:56: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:56: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:56: the top level
configure.ac:57: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:57: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:57: the top level
configure.ac:104: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:104: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:104: the top level
configure.ac:109: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:109: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:109: the top level
configure.ac:110: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:110: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:110: the top level
configure.ac:115: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:115: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:115: the top level
configure.ac:117: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:117: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:117: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:118: the top level
configure.ac:116: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:116: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:116: the top level
configure.ac:130: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:130: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:130: the top level
configure.ac:140: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:140: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:140: the top level
configure.ac:141: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:141: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:141: the top level
configure.ac:147: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:147: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:147: the top level
configure.ac:158: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:158: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:158: the top level
configure.ac:167: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:167: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:167: the top level
configure.ac:170: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:170: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:170: the top level
configure.ac:171: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:171: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
configure.ac:171: the top level
configure.ac:176: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:176: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:176: the top level
configure.ac:183: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:183: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:183: the top level
configure.ac:189: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:189: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:189: the top level
configure.ac:193: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:193: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:193: the top level
configure.ac:194: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:194: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:194: the top level
configure.ac:204: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:204: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:204: the top level
configure.ac:234: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:234: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:234: the top level
configure.ac:250: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:250: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:250: the top level
configure.ac:235: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:235: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:235: the top level
configure.ac:255: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:255: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:255: the top level
configure.ac:256: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:256: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:256: the top level
configure.ac:262: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:262: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:262: the top level
configure.ac:263: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:263: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:263: the top level
configure.ac:275: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:262: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:262: the top level
configure.ac:263: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:263: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:263: the top level
configure.ac:275: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:275: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:275: the top level
configure.ac:276: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:276: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:276: the top level
configure.ac:287: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:287: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:287: the top level
configure.ac:288: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:288: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:288: the top level
configure.ac:299: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:299: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:299: the top level
configure.ac:306: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:306: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:306: the top level
configure.ac:307: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:307: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:307: the top level
configure.ac:300: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:300: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:300: the top level
configure.ac:319: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:319: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:319: the top level
configure.ac:385: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:385: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:385: the top level
configure.ac:386: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:386: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:386: the top level
configure.ac:387: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:387: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:387: the top level
configure.ac:320: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:320: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:320: the top level
configure.ac:391: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:391: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:391: the top level
configure.ac:436: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:436: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:436: the top level
configure.ac:437: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:437: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:437: the top level
configure.ac:438: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:438: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:438: the top level
configure.ac:392: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:392: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:392: the top level
configure.ac:448: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:448: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:448: the top level
configure.ac:503: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:503: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:503: the top level
configure.ac:504: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:504: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:504: the top level
configure.ac:505: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:505: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:505: the top level
configure.ac:449: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:449: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:449: the top level
configure.ac:509: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:509: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:509: the top level
configure.ac:545: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:545: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:545: the top level
configure.ac:546: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:546: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:546: the top level
configure.ac:548: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:548: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:548: the top level
configure.ac:510: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:510: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:510: the top level
configure.ac:657: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:657: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:657: the top level
configure.ac:658: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:658: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:658: the top level
configure.ac:659: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:659: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:659: the top level
configure.ac:559: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:559: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:559: the top level
configure.ac:664: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:664: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:664: the top level
configure.ac:673: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:673: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:673: the top level
configure.ac:685: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:685: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:685: the top level
configure.ac:693: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:693: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:693: the top level
configure.ac:701: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:701: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:701: the top level
configure.ac:709: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:709: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:709: the top level
configure.ac:717: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:717: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:717: the top level
configure.ac:725: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:725: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:725: the top level
configure.ac:726: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:726: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:726: the top level
configure.ac:718: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:718: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:718: the top level
configure.ac:710: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:710: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:710: the top level
configure.ac:702: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:702: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:702: the top level
configure.ac:694: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:694: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:694: the top level
configure.ac:686: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:686: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:686: the top level
configure.ac:674: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:674: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:674: the top level
configure.ac:665: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:665: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:665: the top level
configure.ac:743: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:743: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:743: the top level
configure.ac:744: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:744: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:744: the top level
configure.ac:745: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:745: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:745: the top level
configure.ac:734: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:734: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:734: the top level
configure.ac:746: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:746: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:746: the top level
configure.ac:747: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:747: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:747: the top level
configure.ac:753: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:753: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:753: the top level
configure.ac:760: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:760: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:760: the top level
configure.ac:763: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:763: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:763: the top level
configure.ac:781: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:781: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:781: the top level
configure.ac:817: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:817: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:817: the top level
configure.ac:895: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:895: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:895: the top level
configure.ac:819: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:819: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:819: the top level
configure.ac:819: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:819: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2960: _AC_RUN_IFELSE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2979: AC_RUN_IFELSE is expanded from...
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:819: the top level
configure.ac:819: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:819: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2960: _AC_RUN_IFELSE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2979: AC_RUN_IFELSE is expanded from...
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:819: the top level
configure.ac:903: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:903: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:903: the top level
configure.ac:920: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:920: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:920: the top level
configure.ac:921: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:921: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:921: the top level
configure.ac:904: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:904: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:904: the top level
configure.ac:936: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:936: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:936: the top level
configure.ac:937: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:937: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
configure.ac:937: the top level
configure.ac:957: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:957: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:957: the top level
configure.ac:962: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:962: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:962: the top level
configure.ac:971: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:971: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:971: the top level
configure.ac:972: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:972: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:972: the top level
configure.ac:963: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:963: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:963: the top level
configure.ac:988: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:988: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:988: the top level
configure.ac:995: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:995: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:995: the top level
configure.ac:997: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:997: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:997: the top level
configure.ac:1000: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1000: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
configure.ac:1000: the top level
configure.ac:1000: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:1000: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
configure.ac:1000: the top level
configure.ac:1007: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1007: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1007: the top level
configure.ac:1016: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1016: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1016: the top level
configure.ac:1019: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:1019: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:1019: the top level
configure.ac:1056: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1056: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1056: the top level
configure.ac:1058: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1058: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1058: the top level
configure.ac:1061: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1061: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1061: the top level
configure.ac:1067: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1067: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1067: the top level
configure.ac:1068: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1068: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1068: the top level
configure.ac:1069: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1069: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1069: the top level
configure.ac:1070: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1070: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1070: the top level
configure.ac:1071: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1071: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1071: the top level
configure.ac:1072: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1072: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1072: the top level
configure.ac:1073: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1073: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1073: the top level
configure.ac:1125: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1125: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1125: the top level
configure.ac:1130: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1130: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1130: the top level
configure.ac:1131: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:1131: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
configure.ac:1131: the top level
configure.ac:1139: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1139: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1139: the top level
configure.ac:1140: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1140: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1140: the top level
configure.ac:1151: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1151: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1151: the top level
configure.ac:1152: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:1152: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:1152: the top level
configure.ac:1196: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1196: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1196: the top level
configure.ac:1202: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1202: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1202: the top level
configure.ac:1203: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1203: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1203: the top level
configure.ac:1211: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1211: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1211: the top level
configure.ac:1212: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1212: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1212: the top level
configure.ac:1214: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1214: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1214: the top level
configure.ac:1215: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1215: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1215: the top level
configure.ac:1215: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1215: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2892: _AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2909: AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1215: the top level
configure.ac:1215: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1215: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2892: _AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2909: AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1215: the top level
configure.ac:1215: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1215: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2892: _AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2909: AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1215: the top level
configure.ac:1215: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1215: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2892: _AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2909: AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2892: _AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2909: AC_LINK_IFELSE is expanded from...
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1215: the top level
configure.ac:1239: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1239: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1239: the top level
configure.ac:1240: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:1240: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
configure.ac:1240: the top level
configure.ac:1251: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1251: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1251: the top level
configure.ac:1254: warning: The macro 'AC_TRY_CPP' is obsolete.
configure.ac:1254: You should run autoupdate.
./lib/autoconf/general.m4:2762: AC_TRY_CPP is expanded from...
configure.ac:1254: the top level
configure.ac:1252: warning: The macro 'AC_TRY_CPP' is obsolete.
configure.ac:1252: You should run autoupdate.
./lib/autoconf/general.m4:2762: AC_TRY_CPP is expanded from...
configure.ac:1252: the top level
configure.ac:1260: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1260: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1260: the top level
configure.ac:1261: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1261: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1261: the top level
configure.ac:1267: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1267: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1267: the top level
configure.ac:1268: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1268: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1268: the top level
configure.ac:1274: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1274: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1274: the top level
configure.ac:1275: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1275: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1275: the top level
configure.ac:1281: warning: The macro 'AC_CHECKING' is obsolete.
configure.ac:1281: You should run autoupdate.
./lib/autoconf/general.m4:2499: AC_CHECKING is expanded from...
configure.ac:1281: the top level
configure.ac:1282: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:1282: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:1282: the top level
configure.ac:1320: warning: The macro 'AC_FD_MSG' is obsolete.
configure.ac:1320: You should run autoupdate.
./lib/autoconf/general.m4:400: AC_FD_MSG is expanded from...
configure.ac:1320: the top level
configure.ac:1301: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:1301: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:1301: the top level
configure.ac:1322: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:1322: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
configure.ac:1322: the top level
configure.ac:1345: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1345: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1345: the top level
configure.ac:1356: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1356: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1356: the top level
configure.ac:1363: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1363: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1363: the top level
configure.ac:1379: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1379: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1379: the top level
configure.ac:1382: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1382: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1382: the top level
configure.ac:1397: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1397: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:1397: the top level
configure.ac:1444: warning: AC_OUTPUT should be used without arguments.
configure.ac:1444: You should run autoupdate.
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoheader --force
autoheader: warning: WARNING: Using auxiliary files such as 'acconfig.h', 'config.h.bot'
autoheader: WARNING: and 'config.h.top', to define templates for 'config.h.in'
autoheader: WARNING: is deprecated and discouraged.
autoheader: 
autoheader: WARNING: Using the third argument of 'AC_DEFINE_UNQUOTED' and
autoheader: WARNING: 'AC_DEFINE' allows one to define a template without
autoheader: WARNING: 'acconfig.h':
autoheader: 
autoheader: WARNING:   AC_DEFINE([NEED_FUNC_MAIN], 1,
autoheader:             [Define if a function 'main' is needed.])
autoheader: 
autoheader: WARNING: More sophisticated templates can also be produced, see the
autoheader: WARNING: documentation.
autoreconf: configure.ac: not using Automake
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1 --enable-telnet --enable-pam --with-sys-screenrc=/etc/screenrc --enable-colors256 --enable-rxvt_osc --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
this is screen version 4.9.1
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking for library containing strerror... none required
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for gawk... gawk
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
configure: checking for buggy tools...
- sh  is 'GNU bash, version 5.2.37(1)-release (x86_64-pc-linux-gnu)'.
checking if a system-wide socket dir should be used... yes
checking for the socket dir... (eff_uid ? "/tmp/uscreens" : "/tmp/screens")
configure: checking for Ultrix...
checking for egrep -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
configure: checking for butterfly...
configure: checking for POSIX.1...
- you have a POSIX system
configure: checking for System V...
configure: checking for sequent/ptx...
configure: checking SVR4...
checking for stropts.h... no
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
configure: checking for Solaris 2.x...
configure: checking BSD job jontrol...
- you have jobcontrol
configure: checking setresuid...
configure: checking setreuid...
configure: checking seteuid...
configure: checking execvpe...
configure: checking select...
configure: checking fifos...
- skipping check because we are cross compiling; assuming fifos are usable
configure: checking for broken fifo implementation...
- skipping check because we are cross compiling; assuming fifo implementation is ok
configure: checking sockets...
- skipping check because we are cross compiling; assuming sockets are usable
configure: checking socket implementation...
- skipping check because we are cross compiling; assuming sockets are normal
- skipping check because we are cross compiling; assuming select is ok
configure: checking for tgetent...
configure: checking libcurses...
configure: checking libtermcap...
configure: checking libtermlib...
configure: checking libncursesw...
- skipping check because we are cross compiling; assuming terminfo database is used
configure: checking ospeed...
checking for getpt... yes
checking for openpty... yes
configure: checking default tty permissions/group...
- skipping check because we are cross compiling; assuming ptys are world accessable
configure: checking getutent...
configure: checking ut_host...
checking for utempter.h... no
configure: checking getloadavg...
assuming posix signal definition
configure: checking for crypt and sec libraries...
configure: checking crypt...
configure: checking IRIX sun library...
configure: checking syslog...
configure: checking wait union...
configure: checking for termio or termios...
configure: checking getspnam...
configure: checking getttyent...
configure: checking fdwalk...
configure: checking whether memcpy/memmove/bcopy handles overlapping arguments...
- skipping check because we are cross compiling; use memmove
checking for long file names... yes
checking for vsprintf... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for setenv... checking for nl_langinfo(CODESET)... yes
checking for library containing gethostname... none required
checking for rename... yes
checking for fchmod... yes
checking for fchown... yes
checking for strerror... yes
checking for lstat... yes
checking for _exit... yes
checking for utimes... yes
checking for vsnprintf... yes
checking for getcwd... yes
checking for setlocale... yes
checking for strftime... yes
checking for PAM support... yes
checking for the global screenrc file... configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating config.h
config.status: executing default commands

Now please check the pathnames in the Makefile and in the user
configuration section in config.h.
Then type 'make' to make screen. Good luck.

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
CPP="aarch64-unknown-linux-gnu-gcc -E -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"'" srcdir=. sh ./osdef.sh
AWK=gawk CC="aarch64-unknown-linux-gnu-gcc -g -O2 -D_GNU_SOURCE" srcdir=. sh ./comm.sh
./comm.c:43:9: warning: "bcopy" redefined
   43 | #define bcopy :-(               /* or include screen.h here */
      |         ^~~~~
In file included from ./comm.c:39:
./os.h:143:11: note: this is the location of the previous definition
  143 | #  define bcopy(s,d,len) memmove(d,s,len)
      |           ^~~~~
AWK=gawk srcdir=. sh ./term.sh
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE screen.c
screen.c: In function 'main':
screen.c:1124:16: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 1124 |         (void) chown(SockPath, real_uid, real_gid);
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c:987:5: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
  987 |     setgid(real_gid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1184:5: note: in expansion of macro 'SET_GUID'
 1184 |     SET_GUID();
      |     ^~~~~~~~
screen.c:988:5: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  988 |     setuid(real_uid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1184:5: note: in expansion of macro 'SET_GUID'
 1184 |     SET_GUID();
      |     ^~~~~~~~
screen.c:987:5: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
  987 |     setgid(real_gid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1217:5: note: in expansion of macro 'SET_GUID'
 1217 |     SET_GUID();
      |     ^~~~~~~~
screen.c:988:5: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  988 |     setuid(real_uid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1217:5: note: in expansion of macro 'SET_GUID'
 1217 |     SET_GUID();
      |     ^~~~~~~~
screen.c:987:5: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
  987 |     setgid(real_gid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1244:5: note: in expansion of macro 'SET_GUID'
 1244 |     SET_GUID();
      |     ^~~~~~~~
screen.c:988:5: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  988 |     setuid(real_uid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1244:5: note: in expansion of macro 'SET_GUID'
 1244 |     SET_GUID();
      |     ^~~~~~~~
screen.c:987:5: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
  987 |     setgid(real_gid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1278:5: note: in expansion of macro 'SET_GUID'
 1278 |     SET_GUID();
      |     ^~~~~~~~
screen.c:988:5: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  988 |     setuid(real_uid); \
      |     ^~~~~~~~~~~~~~~~
screen.c:1278:5: note: in expansion of macro 'SET_GUID'
 1278 |     SET_GUID();
      |     ^~~~~~~~
screen.c:1326:3: warning: ignoring return value of 'freopen' declared with attribute 'warn_unused_result' [-Wunused-result]
 1326 |   freopen("/dev/null", "r", stdin);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c:1327:3: warning: ignoring return value of 'freopen' declared with attribute 'warn_unused_result' [-Wunused-result]
 1327 |   freopen("/dev/null", "w", stdout);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c:1332:3: warning: ignoring return value of 'freopen' declared with attribute 'warn_unused_result' [-Wunused-result]
 1332 |   freopen("/dev/null", "w", stderr);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c: In function 'serv_select_fn':
screen.c:3164:7: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 3164 |       write(W_UWP(fore) ? fore->w_pwin->p_ptyfd : fore->w_ptyfd, &ibuf, 1);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c: In function 'CoreDump':
screen.c:1670:3: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1670 |   setgid(getgid());
      |   ^~~~~~~~~~~~~~~~
screen.c:1671:3: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1671 |   setuid(getuid());
      |   ^~~~~~~~~~~~~~~~
screen.c:1685:7: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 1685 |       write(disp->d_userfd, buf, strlen(buf));
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c: In function 'eexit':
screen.c:1863:5: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1863 |     setgid(real_gid);
      |     ^~~~~~~~~~~~~~~~
screen.c:1864:5: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1864 |     setuid(real_uid);
      |     ^~~~~~~~~~~~~~~~
screen.c: In function 'Msg':
screen.c:2129:5: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 2129 |     write(queryflag, buf, strlen(buf));
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c: In function 'Panic':
screen.c:2167:7: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 2167 |       write(D_userfd, buf, strlen(buf));
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
screen.c:2168:7: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 2168 |       write(D_userfd, "\n", 1);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~
screen.c: In function 'QueryMsg':
screen.c:2198:3: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
 2198 |   write(queryflag, buf, strlen(buf));
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE ansi.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE fileio.c
fileio.c: In function 'WriteFile':
fileio.c:431:49: warning: ignoring return value of 'ftruncate' declared with attribute 'warn_unused_result' [-Wunused-result]
  431 |                                                 ftruncate(fd, 0);
      |                                                 ^~~~~~~~~~~~~~~~
fileio.c: In function 'printpipe':
fileio.c:724:17: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
  724 |                 dup(pi[0]);
      |                 ^~~~~~~~~~
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE mark.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE misc.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE resize.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE socket.c
socket.c: In function 'SendErrorMsg':
socket.c:757:10: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  757 |   (void) write(s, (char *) &m, sizeof m);
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
socket.c: In function 'CreateTempDisplay':
socket.c:961:11: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  961 |           write(i, "Attaching from inside of screen?\n", 33);
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
socket.c:972:15: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  972 |               write(i, "Access to session denied.\n", 26);
      |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
socket.c:996:7: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  996 |       write(i, "Could not make display.\n", 24);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE search.c
sh ./tty.sh tty.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE tty.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE term.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE window.c
window.c: In function 'ForkWindow':
window.c:1297:11: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1297 |           dup(slave);
      |           ^~~~~~~~~~
window.c:1348:17: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1348 |                 dup(newfd);
      |                 ^~~~~~~~~~
window.c:1352:15: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1352 |               dup(win->w_ptyfd);
      |               ^~~~~~~~~~~~~~~~~
window.c: In function 'CloseDevice':
window.c:983:13: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
  983 |       (void)chown(wp->w_tty, 0, 0);
      |             ^~~~~~~~~~~~~~~~~~~~~~
window.c: In function 'FreePseudowin':
window.c:1704:9: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 1704 |   (void)chown(pwin->p_tty, 0, 0);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE utmp.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE loadav.c
loadav.c: In function 'GetLoadav':
loadav.c:89:3: warning: ignoring return value of 'fgets' declared with attribute 'warn_unused_result' [-Wunused-result]
   89 |   fgets(buf, sizeof(buf), fp);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE putenv.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE help.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE termcap.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE input.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE attacher.c
aarch64-unknown-linux-gnu-gcc -c -I. -I.  -DETCSCREENRC='"/etc/screenrc"' -DSCREENENCODINGS='"/nix/store/rfr1z83a32v4k6r4afzy28papxcsys6y-screen-aarch64-unknown-linux-gnu-4.9.1/share/screen/utf8encodings"' -DHAVE_CONFIG_H -DGIT_REV=\"\" \
     -g -O2 -D_GNU_SOURCE pty.c
pty.c: In function 'OpenPTY':
pty.c:338:7: error: implicit declaration of function 'openpty'; did you mean 'OpenPTY'? [-Wimplicit-function-declaration]
  338 |   if (openpty(&f, &s, TtyName, NULL, NULL) != 0)
      |       ^~~~~~~
      |       OpenPTY
make: *** [Makefile:82: pty.o] Error 1
```
## Additional context

As far as I can tell based on reports of the same bug for other distributions the root cause is that `pty.c` accidentally forgot to `#include` some header files, but because GCC versions before GCC 14 allowed implicit function declarations and only issued a warning it still compiled. In GCC 14, implicit function declarations now cause a compilation error by default, which triggers this build failure now with the newer compiler.

This bug has been fixed upstream in version 5.0.0, so there are two possibilities to resolve this issue:

- Apply a patch to the screen 4.9.1 sources that adds the missing `#include`s (there is one available at https://git.freifunk-franken.de/mirror/openwrt-packages/src/commit/289bc496ffec870156dca060838cb3666b09fc6c/utils/screen/patches/010-ptyh.patch), or
- update to 5.0.0 directly.

I have a commit that updates to version 5.0.0 in my fork of nixpkgs that I could upstream, but since this is a major update that removed some commands (see release notes at https://savannah.gnu.org/news/?id=10668) and someone else might want to stay at 4.9.1 I'm not sure whether it is better to first fix the bug with 4.9.1 and to update to 5.0.0 in a later PR.

However, I noticed that a similar cross-compilation fix for `unbound` was reverted on the master branch today in commit e554bf17658bd1bfe393dcaca8b8eee6014ddfa1 because it causes a rebuild of basically every package. When I ran  `nixpkgs-review` on my branch to test that the update to version 5.0.0 didn't break anything I aborted once its estimated download size exceeded 300GB, so I guess that touching the `screen` package has a similar effect. I'm thus unsure how to proceed.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250103.a278711`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nixos-unstable, unstable"`
 - nixpkgs: `/nix/store/ndliyv9wgywibbj3wyqiwwx4i7snzyxb-source`

## Notify maintainers

Unfortunately, the `meta.maintainers` list is empty, so I added the reviewers of the last two non-treewide PRs that touched the `screen` package.

@eclairevoyant (PR #318501)
@bjornfor (PR #250511)
@vrthra (PR #250511)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371238
