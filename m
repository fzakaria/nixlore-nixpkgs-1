From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Wed, 14 Aug 2024 04:45:15 +0000
Message-ID: <327323.c2287845826@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2287845826
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra [build](https://hydra.nixos.org/build/269225105/nixlog/1):

```
=================================== FAILURES ===================================
=========================== short test summary info ============================
FAILED gcore/vsioss.py::test_vsioss_6 - assert 0 == 1048577
= 1 failed, 12621 passed, 1422 skipped, 6 deselected, 6 xfailed, 8 warnings in 1260.80s (0:21:00) =
100 - done.
```
