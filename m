From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Thu, 15 Feb 2024 13:24:08 +0000
Message-ID: <285561.rc1491004117@nixpkgs.nixlore.dev>
In-Reply-To: <285561.rc1488532325@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.rc1488532325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1491004117
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    flask
> +    httpx
> +    pydantic
> +    pytestCheckHook
> +    rich
> +    setuptools

```
error: builder for '/nix/store/4annsxfapvaagljlz1vq7iawza6r1md5-python3.11-essentials-openapi-1.0.7.drv' failed with exit code 2;
       last 25 log lines:
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_v2.py:36: in <module>
       >     from tests.common import debug_result
       > tests/common.py:6: in <module>
       >     import pkg_resources
       > E   ModuleNotFoundError: No module named 'pkg_resources'
       > ______________________ ERROR collecting tests/test_v3.py _______________________
       > ImportError while importing test module '/build/source/tests/test_v3.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/lib/python3.11/importlib/__init__.py:126: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_v3.py:46: in <module>
       >     from tests.common import debug_result
       > tests/common.py:6: in <module>
       >     import pkg_resources
       > E   ModuleNotFoundError: No module named 'pkg_resources'
       > =========================== short test summary info ============================
       > ERROR tests/test_cli.py
       > ERROR tests/test_mk_v3.py
       > ERROR tests/test_v2.py
       > ERROR tests/test_v3.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ============================== 4 errors in 0.25s ===============================
       > /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
```
