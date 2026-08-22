From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppadcodegen: init at 2.5.0, python3Packages.pycppad: init at 1.2.4, pinocchio: add cppadcodegen support, eigenpy: clean, coal: clean
Date: Sat, 22 Aug 2026 14:29:46 +0000
Message-ID: <390728.c5380912483@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728#issuecomment-5380912483
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cppadcodegen` fails to build on my darwin machine:

```
96% tests passed, 3 tests failed out of 71

Total Test time (real) =  58.79 sec

The following tests FAILED:
        119 - dummy_derivative (SIGTRAP)
        120 - dummy_derivative_destil (SIGTRAP)
        121 - dummy_derivative_linear (SIGTRAP)
Errors while running CTest
```
