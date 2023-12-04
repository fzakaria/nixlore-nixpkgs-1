From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Mon, 04 Dec 2023 15:10:27 +0000
Message-ID: <264902.c1838848195@nixpkgs.nixlore.dev>
In-Reply-To: <264902@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#issuecomment-1838848195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.protobuf` fails to build with
```
==================================== ERRORS ====================================
_______________________ ERROR collecting minimal_test.py _______________________
ImportError while importing test module '/build/source/python/minimal_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
minimal_test.py:35: in <module>
    from google.protobuf.pyext import _message
E   ImportError: cannot import name '_message' from 'google.protobuf.pyext' (/build/source/python/google/protobuf/pyext/__init__.py)
```
