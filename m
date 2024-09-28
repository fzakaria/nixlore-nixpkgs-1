From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 21:17:48 +0000
Message-ID: <345171.c2380897554@nixpkgs.nixlore.dev>
In-Reply-To: <345171@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#issuecomment-2380897554
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why...

Result of nixpkgs-review pr 345171:

1 package marked as broken and skipped:
qubes-core-vchan-xen

8 packages failed to build:
qemu_xen_4_17 qemu_xen_4_17.debug qemu_xen_4_17.ga xenPackages.xen_4_17-slim xenPackages.xen_4_17-slim.boot xenPackages.xen_4_17-slim.dev xenPackages.xen_4_17-slim.doc xenPackages.xen_4_17-slim.man

       > Traceback (most recent call last):
       >   File "/build/xen-430ce6c/tools/python/setup.py", line 2, in <module>
       >     from distutils.core import setup, Extension
       > ModuleNotFoundError: No module named 'distutils'
       > make[4]: *** [Makefile:24: install] Error 1
       > make[4]: Leaving directory '/build/xen-430ce6c/tools/python'
       > make[3]: *** [/build/xen-430ce6c/tools/../tools/Rules.mk:204: subdir-install-python] Error 2
       > make[3]: Leaving directory '/build/xen-430ce6c/tools'
       > make[2]: *** [/build/xen-430ce6c/tools/../tools/Rules.mk:199: subdirs-install] Error 2
       > make[2]: Leaving directory '/build/xen-430ce6c/tools'
       > make[1]: *** [Makefile:65: install] Error 2
       > make[1]: Leaving directory '/build/xen-430ce6c/tools'
       > make: *** [Makefile:147: install-tools] Error 2
       For full logs, run 'nix log /nix/store/q60mm828jzxvs217p1zrrkg51qqds99n-xen-4.17.5.drv'.
