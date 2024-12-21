From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pmdarima: fix build
Date: Sat, 21 Dec 2024 12:51:32 +0000
Message-ID: <365337.c2558113747@nixpkgs.nixlore.dev>
In-Reply-To: <365337@nixpkgs.nixlore.dev>
References: <365337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365337#issuecomment-2558113747
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 error: builder for '/nix/store/g243arpx8zxialvi1n8m15gakwhw01mh-python3.11-pmdarima-2.0.4.drv' failed with exit code 1;
       last 25 log lines:
       >     json_out["return_val"] = hook(**hook_input["kwargs"])
       >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gqwchd1v1j8ldd7m2mzw8rjihqngp5hv-python3.11-pyproject-hooks-1.2.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
       >     return _build_backend().build_wheel(
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wblvmd5y7izx0z10d1w7ga7zc4apjxmb-python3.11-setuptools-75.1.1/lib/python3.11/site-packages/setuptools/build_meta.py", line 424, in build_wheel
       >     return self._build_with_temp_dir(
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wblvmd5y7izx0z10d1w7ga7zc4apjxmb-python3.11-setuptools-75.1.1/lib/python3.11/site-packages/setuptools/build_meta.py", line 403, in _build_with_temp_dir
       >     self.run_setup()
       >   File "/nix/store/wblvmd5y7izx0z10d1w7ga7zc4apjxmb-python3.11-setuptools-75.1.1/lib/python3.11/site-packages/setuptools/build_meta.py", line 506, in run_setup
       >     super().run_setup(setup_script=setup_script)
       >   File "/nix/store/wblvmd5y7izx0z10d1w7ga7zc4apjxmb-python3.11-setuptools-75.1.1/lib/python3.11/site-packages/setuptools/build_meta.py", line 318, in run_setup
       >     exec(code, locals())
       >   File "<string>", line 371, in <module>
       >   File "<string>", line 360, in do_setup
       >   File "/nix/store/12nkx5irbnfdh06frm3sxs7drdw9ah4r-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/distutils/core.py", line 24, in <module>
       >     from numpy.distutils.command import config, config_compiler, \
       >   File "/nix/store/12nkx5irbnfdh06frm3sxs7drdw9ah4r-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/distutils/command/config.py", line 19, in <module>
       >     from numpy.distutils.mingw32ccompiler import generate_manifest
       >   File "/nix/store/12nkx5irbnfdh06frm3sxs7drdw9ah4r-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/distutils/mingw32ccompiler.py", line 27, in <module>
       >     from distutils.msvccompiler import get_build_version as get_build_msvc_version
       > ModuleNotFoundError: No module named 'distutils.msvccompiler'
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/g243arpx8zxialvi1n8m15gakwhw01mh-python3.11-pmdarima-2.0.4.drv'.
```
