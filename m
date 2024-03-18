From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imagemagick_light fails to build on x86_64-darwin
Date: Mon, 18 Mar 2024 21:53:12 +0000
Message-ID: <297041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297041
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > In file included from MagickCore/animate.c:44:
       > In file included from ./MagickCore/animate-private.h:22:
       > ./MagickCore/xwindow-private.h:34:10: fatal error: 'X11/Xos.h' file not found
       > #include <X11/Xos.h>
       >          ^~~~~~~~~~~
       > In file included from MagickCore/annotate.c:85:
       > ./MagickCore/xwindow-private.h:34:10: fatal error: 'X11/Xos.h' file not found
       > #include <X11/Xos.h>
       >          ^~~~~~~~~~~
       > 1 error generated.
       > 1 error generated.
       > make[1]: *** [Makefile:8751: MagickCore/libMagickCore_7_Q16HDRI_la-annotate.lo] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: *** [Makefile:8744: MagickCore/libMagickCore_7_Q16HDRI_la-animate.lo] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-imagemagick-7.1.1-29.drv-0/source'
       > make: *** [Makefile:6242: all] Error 2
       For full logs, run 'nix log /nix/store/903nn2h8vvb4yndarwpclsz79m9idjjf-imagemagick-7.1.1-29.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297041
