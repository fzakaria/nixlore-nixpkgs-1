From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Mon, 16 Sep 2024 21:23:36 +0000
Message-ID: <277386.c2354056690@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#issuecomment-2354056690
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ results/geo-activity-playground/bin/geo-activity-playground -h
Traceback (most recent call last):
  File "/nix/store/l3wfljsrn4jna6xzajwm5qvcy1lc916l-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/l3wfljsrn4jna6xzajwm5qvcy1lc916l-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/l3wfljsrn4jna6xzajwm5qvcy1lc916l-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/core/overrides.py", line 8, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'
```
