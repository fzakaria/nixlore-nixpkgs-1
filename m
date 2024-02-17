From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.21 -> 9.18.24
Date: Sat, 17 Feb 2024 14:10:50 +0000
Message-ID: <288662.c1950219459@nixpkgs.nixlore.dev>
In-Reply-To: <288662@nixpkgs.nixlore.dev>
References: <288662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288662#issuecomment-1950219459
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! It failed with my system
@risicle  @LeSuisse
```
netmgr/tcpdns.c:277: REQUIRE(((mgr) != ((void *)0) && ((const isc__magic_t *)(mgr))->magic == ((('N') << 24 | ('E') << 16 | ('T') << 8 | ('M'))))) failed, back trace
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(+0x3cba0)[0x7ffff7f65ba0]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_assertion_failed+0xa)[0x7ffff7f65afa]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_nm_tcpdnsconnect+0x451)[0x7ffff7f5b2d1]
/build/bind-9.18.24/tests/isc/.libs/lt-netmgr_test[0x40a979]
/build/bind-9.18.24/tests/isc/.libs/lt-netmgr_test[0x407e24]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc__trampoline_run+0x15)[0x7ffff7f8cd15]
/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libc.so.6(+0x8b383)[0x7ffff76a2383]
/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libc.so.6(+0x10e00c)[0x7ffff772500c]
netmgr/tcpdns.c:277: REQUIRE(((mgr) != ((void *)0) && ((const isc__magic_t *)(mgr))->magic == ((('N') << 24 | ('E') << 16 | ('T') << 8 | ('M'))))) failed, back trace
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(+0x3cba0)[0x7ffff7f65ba0]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_assertion_failed+0xa)[0x7ffff7f65afa]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_nm_tcpdnsconnect+0x451)[0x7ffff7f5b2d1]
FAIL netmgr_test (exit status: 134)

```
