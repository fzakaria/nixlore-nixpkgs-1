From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.0 -> 3.9.1
Date: Wed, 03 Jul 2024 11:38:42 +0000
Message-ID: <322663.c2205873811@nixpkgs.nixlore.dev>
In-Reply-To: <322663@nixpkgs.nixlore.dev>
References: <322663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322663#issuecomment-2205873811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fixes the build after staging-next #322145
```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
Perhaps you meant to use a mark?
= 1 failed, 12560 passed, 1418 skipped, 6 deselected, 6 xfailed, 8 warnings in 872.99s (0:14:32) =
```
(at least if you fix the hash;  python 3.11 -> 3.12 is probably the trigger)
