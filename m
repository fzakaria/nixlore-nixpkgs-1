From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: 2006 -> 2024.06.12.0
Date: Mon, 02 Sep 2024 02:39:44 +0000
Message-ID: <336597.c2323675369@nixpkgs.nixlore.dev>
In-Reply-To: <336597@nixpkgs.nixlore.dev>
References: <336597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336597#issuecomment-2323675369
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336597` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cernlib

  Errors:
```
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:56:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(User, UGINIT, uginit_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:57:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(User, UGLAST, uglast_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:66:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, DOST,   dost_,   double);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:67:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, EEXLVL, eexlvl_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:68:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, EVENTV, eventv_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:69:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, EVEVAP, evevap_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:70:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, EVVINI, evvini_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:71:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, FKENER, fkener_, double);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:72:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, FKZERO, fkzero_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:73:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, NIZLNW, nizlnw_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:74:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, NUCREL, nucrel_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:75:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, RACO,   raco_,   void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:76:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, SAMCST, samcst_, void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:77:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, SIGEL,  sigel_,  void);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:78:1: error: aliases are not supported on darwin
cernlib> WEAKDUMMY(Fluka, SITSAO, sitsao_, double);
cernlib> ^
cernlib> /tmp/nix-build-cernlib-2024.06.12.0.drv-0/cernlib-cernlib-2024.06.12.0-free/geant321/gkine/dummy.c:22:24: note: expanded from macro 'WEAKDUMMY'
cernlib>         __attribute__ ((weak, alias (stringify(underline(fortranname_))) ))
cernlib>                               ^
cernlib> 1 warning and 15 errors generated.
cernlib> make[2]: *** [geant321/CMakeFiles/geant321_static.dir/build.make:7212: geant321/CMakeFiles/geant321_static.dir/gkine/dummy.c.o] Error 1
cernlib> make[1]: *** [CMakeFiles/Makefile2:4894: geant321/CMakeFiles/geant321_static.dir/all] Error 2
```
