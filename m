From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-05-30
Date: Wed, 18 Jun 2025 17:29:34 +0000
Message-ID: <412425.c2985140897@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425#issuecomment-2985140897
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

legacyPackages.aarch64-darwin.python312Packages.adios2 failed after this pr been merged to master.
The pythonImports check failed.
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ji7b3kxqivzqkgk5vl6m16nplyvv4ry2-adios2-2.10.2/lib/python3.12/site-packages/adios2/__init__.py", line 7, in <module>
    import adios2.bindings
  File "/nix/store/ji7b3kxqivzqkgk5vl6m16nplyvv4ry2-adios2-2.10.2/lib/python3.12/site-packages/adios2/bindings/__init__.py", line 1, in <module>
    from .adios2_bindings import *
ImportError: dlopen(/nix/store/ji7b3kxqivzqkgk5vl6m16nplyvv4ry2-adios2-2.10.2/lib/python3.12/site-packages/adios2/bindings/adios2_bindings.cpython-312-darwin.so, 0x0002): symbol not found in flat namespace '_PyDict_GetItemStringRef'
```
