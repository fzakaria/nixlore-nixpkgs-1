From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw8852cu: init at unstable-2024-04-28
Date: Sun, 08 Sep 2024 11:30:06 +0000
Message-ID: <340485.c2336649879@nixpkgs.nixlore.dev>
In-Reply-To: <340485@nixpkgs.nixlore.dev>
References: <340485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340485#issuecomment-2336649879
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `/nix/store/psaqw3vgd4nphlv6argh5iqniq73gay2-rtw8852cu-4.19.321-unstable-2024-04-28.drv`
- `/nix/store/fjasvhgrfxn2xnqy4i28n7clmgqvyqv4-rtw8852cu-4.19.315-unstable-2024-04-28.drv`
```
#error "CONFIG_IEEE80211_BAND_6GHZ supported only on kernel versions 5.4.0 or newer"
```
---
- `/nix/store/69v7gf0a5dm7hk74i5rjww2yzlqipi78-rtw8852cu-6.1.92-unstable-2024-04-28.drv`
- `/nix/store/rdhs1h4i12zarwqnsbrq9s9mda1g0hy9-rtw8852cu-6.1.108-unstable-2024-04-28.drv`
```
/build/source/os_dep/linux/ioctl_cfg80211.c: In function 'rtw_cfg80211_ch_switch_notify':
/build/source/os_dep/linux/ioctl_cfg80211.c:273:9: error: too many arguments to function 'cfg80211_ch_switch_notify'
  273 |         cfg80211_ch_switch_notify(adapter->pnetdev, &chdef, 0, 0);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/include/osdep_service_linux.h:104,
                 from /build/source/include/osdep_service.h:45,
                 from /build/source/include/drv_types.h:25,
                 from /build/source/os_dep/linux/ioctl_cfg80211.c:17:
/nix/store/lqn99m1v9w1hvvkm4smgbpqkn3zjvfmz-linux-hardened-6.1.92-dev/lib/modules/6.1.92-hardened1/source/include/net/cfg80211.h:8389:6: note: declared here
 8389 | void cfg80211_ch_switch_notify(struct net_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
```
---
- `/nix/store/psbrx1nsw6i0kw94phprf8j0f99a2znk-rtw8852cu-6.6.32-unstable-2024-04-28.drv`
- `/nix/store/qnvdvl06cyma4b49x3166bbsd34cmdj2-rtw8852cu-5.10.218-unstable-2024-04-28.drv`
- `/nix/store/z5mac8lw5ilgww1b8qgmslnziqqjwqc3-rtw8852cu-5.4.277-unstable-2024-04-28.drv`
- `/nix/store/y77r17mpqjjryqa9mg773zs6vmjx8585-rtw8852cu-5.15.160-unstable-2024-04-28.drv`
```
/build/source/phl/phl_cmd_ps.c: In function 'phl_register_ps_module':
/build/source/phl/phl_cmd_ps.c:2387:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [-Werror=designated-init]
 2387 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:2387:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:2387:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:2387:44: note: (near initialization for 'bk_ops.<anonymous>')
```
and/or
```
/build/source/phl/phl_cmd_btc.c: In function 'phl_register_btc_module':
/build/source/phl/phl_cmd_btc.c:840:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [-Werror=designated-init]
  840 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_btc.c:840:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_btc.c:840:44: error: invalid initializer
/build/source/phl/phl_cmd_btc.c:840:44: note: (near initialization for 'bk_ops.<anonymous>')
```
