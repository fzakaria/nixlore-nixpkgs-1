From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian, xapian-omega, python3Packages.xapian: 1.4.27 -> 1.4.28
Date: Wed, 16 Jul 2025 14:46:43 +0000
Message-ID: <400106.c3078951231@nixpkgs.nixlore.dev>
In-Reply-To: <400106@nixpkgs.nixlore.dev>
References: <400106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400106#issuecomment-3078951231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400106 --package python312Packages.xapian --package python313Packages.xapian --package xapian --package xapian-omega`
Commit: `1cea4fb1f6a3c520b38841ef41ffe573005b19cf`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.xapian
- python313Packages.xapian
- xapian
- xapian-omega
- xapian.doc (xapian.doc.doc, xapian.doc.man)
- xapian.man (xapian.man.doc, xapian.man.man)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.xapian
- python313Packages.xapian
- xapian
- xapian-omega
- xapian.doc (xapian.doc.doc, xapian.doc.man)
- xapian.man (xapian.man.doc, xapian.man.man)

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- python312Packages.xapian
- python313Packages.xapian
- xapian
- xapian-omega
- xapian.doc (xapian.doc.doc, xapian.doc.man)
- xapian.man (xapian.man.doc, xapian.man.man)

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python312Packages.xapian
- python313Packages.xapian
- xapian
- xapian-omega
- xapian.doc (xapian.doc.doc, xapian.doc.man)
- xapian.man (xapian.man.doc, xapian.man.man)

---

Error logs: `x86_64-darwin`

xapian
<pre>Running tests with tamil stemmer...
Running test: stemdict... SKIPPED
Running tests with turkish stemmer...
Running test: stemdict... SKIPPED
PASS: stemtest
Running test: ioblock1... SKIPPED
PASS: unittest
========================================
1 of 4 tests failed
Please report to https://xapian.org/bugs
========================================
make[4]: *** [Makefile:1078: check-TESTS] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-1/xapian-core-1.4.28/tests'
make[3]: *** [Makefile:1204: check-am] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-1/xapian-core-1.4.28/tests'
make[2]: *** [Makefile:1206: check] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-1/xapian-core-1.4.28/tests'
make[1]: *** [Makefile:3505: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-1/xapian-core-1.4.28'
make: *** [Makefile:3801: check] Error 2</pre>

---

Error logs: `aarch64-darwin`

xapian
<pre>Running tests with tamil stemmer...
Running test: stemdict... SKIPPED
Running tests with turkish stemmer...
Running test: stemdict... SKIPPED
PASS: stemtest
Running test: ioblock1... SKIPPED
PASS: unittest
========================================
1 of 4 tests failed
Please report to https://xapian.org/bugs
========================================
make[4]: *** [Makefile:1078: check-TESTS] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-0/xapian-core-1.4.28/tests'
make[3]: *** [Makefile:1204: check-am] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-0/xapian-core-1.4.28/tests'
make[2]: *** [Makefile:1206: check] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-0/xapian-core-1.4.28/tests'
make[1]: *** [Makefile:3505: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-xapian-1.4.28.drv-0/xapian-core-1.4.28'
make: *** [Makefile:3801: check] Error 2</pre>

---

No clear error for darwin. Could be sandbox related, could not be - I don't know.
