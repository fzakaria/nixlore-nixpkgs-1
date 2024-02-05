From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 05 Feb 2024 14:53:01 +0000
Message-ID: <282133.rc1478378981@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1478378981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/fastcap-mulglobal-drop-conflicting-lib.patch b/pkgs/by-name/fa/fastcap/fastcap-mulglobal-drop-conflicting-lib.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- nix-build-fastcap-2.0-18Sep92.drv-1/src/mulGlobal.h.orig	2015-07-21 15:58:49.199101566 +0200
> ++++ nix-build-fastcap-2.0-18Sep92.drv-1/src/mulGlobal.h	2015-07-21 16:18:39.456751313 +0200
> +@@ -57,7 +57,7 @@
> + /* time variables/structs */
> + #ifndef _TIME_                  /* if not on a Sun4 */
> + #ifndef NEWS                    /* if not on a NWS-38XX */
> +-#include <time.h>
> ++//#include <time.h>

```suggestion
```
that's probably less confusing especially in error messages
