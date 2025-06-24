From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [25.05] lixPackageSets.*: fix for CVE-2025-46415 and CVE-2025-46416
Date: Tue, 24 Jun 2025 16:01:36 +0000
Message-ID: <419583.c3001069355@nixpkgs.nixlore.dev>
In-Reply-To: <419583@nixpkgs.nixlore.dev>
References: <419583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419583#issuecomment-3001069355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `lixPackageSets.git` misses a python dependency for tests
```
______________________ ERROR collecting lang/test_lang.py ______________________
ImportError while importing test module '/build/pytest-of-nixbld/pytest-0/popen-gw5/test_updates_expected_output_f0/functional2/lang/test_lang.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
lang/test_lang.py:11: in <module>
    from functional2.lang.lang_util import LangTest, fetch_all_lang_tests, LangTestRunner
lang/lang_util.py:10: in <module>
    import toml
E   ModuleNotFoundError: No module named 'toml'
