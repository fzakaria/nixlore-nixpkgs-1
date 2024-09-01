From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Sun, 01 Sep 2024 14:16:01 +0000
Message-ID: <327323.c2323359249@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2323359249
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra [build](https://hydra.nixos.org/build/268354064/nixlog/1) :
> 
> ```
> =========================== short test summary info ============================
> FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
> Perhaps you meant to use a mark?
> FAILED gcore/vsioss.py::test_vsioss_6 - AssertionError: /vsioss/oss_fake_bucket4/large_file_completemultipart_403_error.bin
> assert 0 == 1048577
> = 2 failed, 11209 passed, 2684 skipped, 11 deselected, 6 xfailed, 8 warnings in 543.32s (0:09:03) =
> 100 - done.
> ```

Same here: https://hydra.nixos.org/build/270279945/nixlog/1/tail

```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
Perhaps you meant to use a mark?
= 1 failed, 12783 passed, 1425 skipped, 6 deselected, 6 xfailed, 8 warnings in 869.79s (0:14:29) =
100 - done.
```
