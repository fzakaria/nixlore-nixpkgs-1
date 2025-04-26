From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852bu: init at f6aaa3c
Date: Sat, 26 Apr 2025 21:44:51 +0000
Message-ID: <306247.c2832638590@nixpkgs.nixlore.dev>
In-Reply-To: <306247@nixpkgs.nixlore.dev>
References: <306247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306247#issuecomment-2832638590
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lonyelon sorry to bother you on an old thread - I see you have kept this package up to date but no matter which version I use I get the same error (missing drv_types.h header file?)
```
       last 25 log lines:
       >    17 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/891qcsv4m0plkrqcpgk3p1qxbqbs97vy-linux-6.14.3-dev/lib/modules/6.14.3/source/scripts/Makefile.build:207: os_dep/linux/ioctl_cfg80211.o] Error 1
       > os_dep/linux/rtw_cfgvendor.c:16:10: fatal error: drv_types.h: No such file or directory
       >    16 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/891qcsv4m0plkrqcpgk3p1qxbqbs97vy-linux-6.14.3-dev/lib/modules/6.14.3/source/scripts/Makefile.build:207: os_dep/linux/rtw_cfgvendor.o] Error 1
       > os_dep/linux/os_ch_utils.c:17:10: fatal error: drv_types.h: No such file or directory
       >    17 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/891qcsv4m0plkrqcpgk3p1qxbqbs97vy-linux-6.14.3-dev/lib/modules/6.14.3/source/scripts/Makefile.build:207: os_dep/linux/os_ch_utils.o] Error 1
       > os_dep/linux/wifi_regd.c:16:10: fatal error: drv_types.h: No such file or directory
       >    16 | #include <drv_types.h>

```
Wondering if you know of a quick fix?
