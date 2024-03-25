From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xapian tests fail
Date: Mon, 25 Mar 2024 03:43:33 +0000
Message-ID: <298828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298828
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Running test: ioblock1... FAILED                                  
FAIL: unittest
========================================
1 of 4 tests failed
Please report to https://xapian.org/bugs
========================================
make[4]: *** [Makefile:1076: check-TESTS] Error 1
make[4]: Leaving directory '/build/xapian-core-1.4.24/tests'
make[3]: *** [Makefile:1202: check-am] Error 2
make[3]: Leaving directory '/build/xapian-core-1.4.24/tests'
make[2]: *** [Makefile:1204: check] Error 2
make[2]: Leaving directory '/build/xapian-core-1.4.24/tests'
make[1]: *** [Makefile:3518: check-recursive] Error 1
make[1]: Leaving directory '/build/xapian-core-1.4.24'
make: *** [Makefile:3814: check] Error 2
error: builder for '/nix/store/qcvsrmq38bsr4js72slr78d56bj26074-xapian-1.4.24.drv' failed with exit code 2;
       last 10 log lines:
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A xapian (without substituter)

### Additional context
nixpkgs f389216cf54c95d8071cb98a36ccf8f94485e585 
release-23.11

### Notify maintainers
@matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298828
