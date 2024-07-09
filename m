From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvswitch: 3.3.0 -> 3.3.1
Date: Tue, 09 Jul 2024 15:34:16 +0000
Message-ID: <325259.c2218033786@nixpkgs.nixlore.dev>
In-Reply-To: <325259@nixpkgs.nixlore.dev>
References: <325259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325259#issuecomment-2218033786
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
## ------------- ##
## Test results. ##
## ------------- ##

ERROR: 2624 tests were run,
3 failed unexpectedly.
13 tests were skipped.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send 'tests/testsuite.log' and all information you think might help:

   To: <bugs@openvswitch.org>
   Subject: [openvswitch 3.3.1] testsuite: 1886 1887 2318 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below 'tests/testsuite.dir'.

## ----------------------------- ##
## openvswitch 3.3.1 test suite. ##
## ----------------------------- ##

ovsdb-server miscellaneous features

1886: truncating corrupted database log               FAILED (ovsdb-server.at:74)
1887: truncating database log with bad transaction    FAILED (ovsdb-server.at:120)

OVSDB -- interface description language (IDL)

2318: simple idl, conditional, multiple tables - Python3 - SSL ok

## ------------- ##
## Test results. ##
## ------------- ##

ERROR: All 3 tests were run,
2 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send 'tests/testsuite.log' and all information you think might help:

   To: <bugs@openvswitch.org>
   Subject: [openvswitch 3.3.1] testsuite: 1886 1887 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below 'tests/testsuite.dir'.

make[2]: *** [Makefile:6985: check-local] Error 1
make[2]: Leaving directory '/build/openvswitch-3.3.1'
make[1]: *** [Makefile:5719: check-am] Error 2
make[1]: Leaving directory '/build/openvswitch-3.3.1'
make: *** [Makefile:5721: check] Error 2
```
