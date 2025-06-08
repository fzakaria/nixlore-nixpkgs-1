From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sun, 08 Jun 2025 10:48:30 +0000
Message-ID: <409007.c2953920836@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2953920836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to launch the binary and got the following error:
```
Traceback (most recent call last):
  File "/nix/store/vzycdk5nwaihch9p7bxfmslv02b9zcw5-harlequin-2.1.2/bin/.harlequin-wrapped", line 6, in <module>
    from harlequin.cli import harlequin
  File "/nix/store/9mw834n9pdrj1q0gw957h6n97185jky4-harlequin-2.1.2/lib/python3.12/site-packages/harlequin/__init__.py", line 1, in <module>
    from harlequin.adapter import HarlequinAdapter, HarlequinConnection, HarlequinCursor
  File "/nix/store/9mw834n9pdrj1q0gw957h6n97185jky4-harlequin-2.1.2/lib/python3.12/site-packages/harlequin/adapter.py", line 7, in <module>
    from textual_fastdatatable.backend import AutoBackendType
  File "/nix/store/x5zbs2mr53c7xy57i2qrq9p6g9sb1wp0-python3.12-textual-fastdatatable-0.12.0/lib/python3.12/site-packages/textual_fastdatatable/__init__.py", line 1, in <module>
    from textual_fastdatatable.backend import (
  File "/nix/store/x5zbs2mr53c7xy57i2qrq9p6g9sb1wp0-python3.12-textual-fastdatatable-0.12.0/lib/python3.12/site-packages/textual_fastdatatable/backend.py", line 18, in <module>
    import pyarrow as pa
  File "/nix/store/rkd6fklax9ksv7zqf7bb6b240d6x4ii5-python3.12-pyarrow-20.0.0/lib/python3.12/site-packages/pyarrow/__init__.py", line 61, in <module>
    import pyarrow.lib as _lib
ModuleNotFoundError: No module named 'pyarrow.lib'
```
Is this another undeclared dependency?
