From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Sun, 10 Mar 2024 21:44:56 +0000
Message-ID: <291462.c1987372475@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1987372475
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bin/magika seems to be broken
```
./results/python311Packages.magika/bin/magika 
Traceback (most recent call last):
  File "/nix/store/8dd9sqp5vvvjzww0a9iw46vf5jv32vw7-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/8dd9sqp5vvvjzww0a9iw46vf5jv32vw7-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/8dd9sqp5vvvjzww0a9iw46vf5jv32vw7-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/overrides.py", line 8, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

```
we should also expose magika as top level attribute via

`toPythonApplication function`
https://nixos.org/manual/nixpkgs/stable/
