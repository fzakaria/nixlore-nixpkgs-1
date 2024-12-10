From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.8 -> 1.4.0
Date: Tue, 10 Dec 2024 04:54:01 +0000
Message-ID: <363213.r2490968778@nixpkgs.nixlore.dev>
In-Reply-To: <363213@nixpkgs.nixlore.dev>
References: <363213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363213#pullrequestreview-2490968778
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes look okay.

Non-GNOME version is broken but that is not a regression:

```
In file included from auth-dialog/main.c:23:
./shared/nm-default.h:49:10: fatal error: nm-version.h: No such file or directory
   49 | #include "nm-version.h"
      |          ^~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:1485: auth-dialog/nm_vpnc_auth_dialog-main.o] Error 1
make[2]: Leaving directory '/build/NetworkManager-vpnc-1.4.0'
make[1]: *** [Makefile:1691: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-vpnc-1.4.0'
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
