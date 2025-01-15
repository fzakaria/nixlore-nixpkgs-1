From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 15 Jan 2025 07:43:34 +0000
Message-ID: <371449.c2591847550@nixpkgs.nixlore.dev>
In-Reply-To: <371449@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#issuecomment-2591847550
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing on darwin with:
>
> ```
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
>   File "<string>", line 1, in <lambda>
>   File "/nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
>   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
>   File "/nix/store/z21xzks0wrcxmz6xgx1pijzqiadi1k69-python3.12-biosppy-2.2.2/lib/python3.12/site-packages/biosppy/inter_plotting/__init__.py", line 18, in <module>
>     from . import ecg, acc
>   File "/nix/store/z21xzks0wrcxmz6xgx1pijzqiadi1k69-python3.12-biosppy-2.2.2/lib/python3.12/site-packages/biosppy/inter_plotting/ecg.py", line 20, in <module>
>     from tkinter import *
>   File "/nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/lib/python3.12/tkinter/__init__.py", line 38, in <module>
>     import _tkinter # If this fails your Python may not be configured for Tk
>     ^^^^^^^^^^^^^^^
> ModuleNotFoundError: No module named '_tkinter'
> ```
I could add it as an optional dependency on darwin builds but I don't have a machine to test for other failures
