From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Thu, 01 May 2025 14:05:29 +0000
Message-ID: <386514.c2844908408@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2844908408
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swtpm build error

```
Could not setup softhsm:
Need softhsm2-util from softhsm2 package
softhsm needs to be v2.3.0 or greater and pkcs11 correctly configured
Need softhsm2-util from softhsm2 package
SKIP test_tpm2_swtpm_localca_pkcs11.test (exit status: 77)

============================================================================
Testsuite summary for swtpm 0.10.0
============================================================================
# TOTAL: 77
# PASS:  60
# SKIP:  16
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
============================================================================
make[3]: *** [Makefile:774: test-suite.log] Error 1
make[3]: Leaving directory '/build/source/tests'
make[2]: *** [Makefile:882: check-TESTS] Error 2
make[2]: Leaving directory '/build/source/tests'
make[1]: *** [Makefile:1480: check-am] Error 2
make[1]: Leaving directory '/build/source/tests'
make: *** [Makefile:483: check-recursive] Error 1
```
