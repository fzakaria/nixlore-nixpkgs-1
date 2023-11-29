From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Wed, 29 Nov 2023 16:50:10 +0000
Message-ID: <269633.c1832322917@nixpkgs.nixlore.dev>
In-Reply-To: <269633@nixpkgs.nixlore.dev>
References: <269633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633#issuecomment-1832322917
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to pin `versioningit` in home-assistant as well. I can take a look tater today or tomorrow.
```
versioningit> ____________________ ERROR collecting test/test_end2end.py _____________________
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py:341: in from_call
versioningit>     result: Optional[TResult] = func()
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py:372: in <lambda>
versioningit>     call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py:531: in collect
versioningit>     self._inject_setup_module_fixture()
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py:545: in _inject_setup_module_fixture
versioningit>     self.obj, ("setUpModule", "setup_module")
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py:310: in obj
versioningit>     self._obj = obj = self._getobj()
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py:528: in _getobj
versioningit>     return self._importtestmodule()
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py:617: in _importtestmodule
versioningit>     mod = import_path(self.path, mode=importmode, root=self.config.rootpath)
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/pathlib.py:567: in import_path
versioningit>     importlib.import_module(module_name)
versioningit> /nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py:126: in import_module
versioningit>     return _bootstrap._gcd_import(name[level:], package, level)
versioningit> <frozen importlib._bootstrap>:1204: in _gcd_import
versioningit>     ???
versioningit> <frozen importlib._bootstrap>:1176: in _find_and_load
versioningit>     ???
versioningit> <frozen importlib._bootstrap>:1147: in _find_and_load_unlocked
versioningit>     ???
versioningit> <frozen importlib._bootstrap>:690: in _load_unlocked
versioningit>     ???
versioningit> /nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/assertion/rewrite.py:186: in exec_module
versioningit>     exec(co, module.__dict__)
versioningit> test/test_end2end.py:95: in <module>
versioningit>     [
versioningit> test/test_end2end.py:95: in <listcomp>
versioningit>     [
versioningit> test/test_end2end.py:78: in mkcases
versioningit>     details = details_cls.model_validate_json(
versioningit> E   AttributeError: type object 'CaseDetails' has no attribute 'model_validate_json'
versioningit> =========================== short test summary info ============================
versioningit> ERROR test/test_end2end.py - AttributeError: type object 'CaseDetails' has no attribute 'model_validate_...
versioningit> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
versioningit> =============================== 1 error in 0.25s ===============================
```
