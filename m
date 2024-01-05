From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-assistant: 2024.1.0 -> 2024.1.1
Date: Fri, 05 Jan 2024 18:23:01 +0000
Message-ID: <278962.c1879088554@nixpkgs.nixlore.dev>
In-Reply-To: <278962@nixpkgs.nixlore.dev>
References: <278962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278962#issuecomment-1879088554
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure details
```
__________________ ERROR collecting tests/test_openwebifpy.py __________________
ImportError while importing test module '/build/openwebifpy-4.0.4/tests/test_openwebifpy.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_openwebifpy.py:5: in <module>
    import openwebif.api
openwebif/api.py:26: in <module>
    from .enums import (
openwebif/enums.py:3: in <module>
    from enum import IntEnum, StrEnum
E   ImportError: cannot import name 'StrEnum' from 'enum' (/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python3.10/enum.py)
=========================== short test summary info ============================
ERROR tests/test_openwebifpy.py
```
