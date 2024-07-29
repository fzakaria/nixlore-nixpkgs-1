From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Mon, 29 Jul 2024 09:58:19 +0000
Message-ID: <327323.c2255504329@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2255504329
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra [build](https://hydra.nixos.org/build/245129960/nixlog/1):

```
=========================== short test summary info ============================
FAILED ogr/ogr_gpkg.py::test_ogr_gpkg_background_rtree_build[None-on_disk] - AssertionError: assert 0 == 1000
= 1 failed, 11394 passed, 1590 skipped, 6 deselected, 6 xfailed, 40 warnings in 741.96s (0:12:21) =
...60...70...80...90...100 - done.
/nix/store/ch57cwfzm3q792wsllq4f05zr9nrfc69-stdenv-darwin/setup: line 1562: pop_var_context: head of shell_variables not a function context
```
