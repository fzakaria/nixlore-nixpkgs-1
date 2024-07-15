From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Mon, 15 Jul 2024 15:14:22 +0000
Message-ID: <327323.c2228747182@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2228747182
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik We should probably add the 2 tests here that failed on Hydra:

https://github.com/OSGeo/gdal/issues/9887#issuecomment-2225823879

```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
FAILED gcore/vsioss.py::test_vsioss_6 - AssertionError: (1, 2)

```
