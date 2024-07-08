From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav
Date: Mon, 08 Jul 2024 16:27:41 +0000
Message-ID: <325510.c2214612827@nixpkgs.nixlore.dev>
In-Reply-To: <325510@nixpkgs.nixlore.dev>
References: <325510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325510#issuecomment-2214612827
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ease of access, the error in question:
```
Connected to MAKE jobserver
    Start 1: libclamav
    Start 2: libclamav_rust
    Start 3: clamscan
    Start 4: clamd
    Start 5: sigtool
1/5 Test #3: clamscan .........................***Failed    0.43 sec

----------------------------------------------------------------------
Ran 0 tests in 0.000s

NO TESTS RAN

2/5 Test #5: sigtool ..........................   Passed    0.84 sec
3/5 Test #2: libclamav_rust ...................   Passed    8.40 sec
4/5 Test #1: libclamav ........................   Passed   10.56 sec
5/5 Test #4: clamd ............................   Passed   15.28 sec

80% tests passed, 1 tests failed out of 5

Total Test time (real) =  15.30 sec

The following tests FAILED:
          3 - clamscan (Failed)
Errors while running CTest
```
