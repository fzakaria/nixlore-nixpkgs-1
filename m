From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind: 9.18.21 -> 9.18.24 #288662
Date: Sat, 17 Feb 2024 21:17:10 +0000
Message-ID: <289554.c1950346712@nixpkgs.nixlore.dev>
In-Reply-To: <289554@nixpkgs.nixlore.dev>
References: <289554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289554#issuecomment-1950346712
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find build directory in /tmp, I think it was cleaned
Do you need 'tests/isc/test-suite.log' file for upstream?
I can not create shell.nix to build 'bind' by myself right now, but I can spend some time to learn 'nix pills' (finally) to do it
Or can you write this code for me to let me make this tests with my hardware?
=)

```
============================================================================
Testsuite summary for BIND 9.18.24
============================================================================
# TOTAL: 32
# PASS:  31
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/isc/test-suite.log
Please report to https://gitlab.isc.org/isc-projects/bind9/-/issues/new?issuable_template=Bug
============================================================================
make[4]: *** [Makefile:1299: test-suite.log] Error 1
make[4]: Leaving directory '/build/bind-9.18.24/tests/isc'
make[3]: *** [Makefile:1407: check-TESTS] Error 2
make[3]: Leaving directory '/build/bind-9.18.24/tests/isc'
make[2]: *** [Makefile:1697: check-am] Error 2
make[2]: Leaving directory '/build/bind-9.18.24/tests/isc'
make[1]: *** [Makefile:518: unit-recursive] Error 1
make[1]: Leaving directory '/build/bind-9.18.24/tests'
make: *** [Makefile:625: unit-recursive] Error 1


```
