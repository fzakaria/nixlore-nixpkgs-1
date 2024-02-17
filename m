From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.21 -> 9.18.24
Date: Sat, 17 Feb 2024 14:14:46 +0000
Message-ID: <288662.c1950220519@nixpkgs.nixlore.dev>
In-Reply-To: <288662@nixpkgs.nixlore.dev>
References: <288662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288662#issuecomment-1950220519
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv'...
error: builder for '/nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv' failed with exit code 2;
       last 10 log lines:
       > ============================================================================
       > make[4]: *** [Makefile:1299: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[3]: *** [Makefile:1407: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[2]: *** [Makefile:1697: check-am] Error 2
       > make[2]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[1]: *** [Makefile:518: unit-recursive] Error 1
       > make[1]: Leaving directory '/build/bind-9.18.24/tests'
       > make: *** [Makefile:625: unit-recursive] Error 1
       For full logs, run 'nix log /nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv'.

```
