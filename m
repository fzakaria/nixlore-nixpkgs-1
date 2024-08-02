From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Fri, 02 Aug 2024 09:42:08 +0000
Message-ID: <327323.c2264984589@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2264984589
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra [build](https://hydra.nixos.org/build/268354064/nixlog/1) :

```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
Perhaps you meant to use a mark?
FAILED gcore/vsioss.py::test_vsioss_6 - AssertionError: /vsioss/oss_fake_bucket4/large_file_completemultipart_403_error.bin
assert 0 == 1048577
= 2 failed, 11209 passed, 2684 skipped, 11 deselected, 6 xfailed, 8 warnings in 543.32s (0:09:03) =
100 - done.
```
