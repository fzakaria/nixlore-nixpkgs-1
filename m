From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Fri, 12 Jul 2024 15:22:57 +0000
Message-ID: <302137.c2225820147@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2225820147
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on NixOS 24.05 all gdal 3.8.5 has the following test failure; this means all packages that depend on gdal are not in the NIxOS binary cache and cause massige user rebuilds:

https://hydra.nixos.org/build/264897721

```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
FAILED gcore/vsioss.py::test_vsioss_6 - AssertionError: (1, 2)
= 2 failed, 11770 passed, 1350 skipped, 6 deselected, 6 xfailed, 43 warnings in 738.79s (0:12:18) =
```
