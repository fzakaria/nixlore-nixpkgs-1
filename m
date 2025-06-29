From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 5.6.0 -> 6.0.0
Date: Sun, 29 Jun 2025 21:58:52 +0000
Message-ID: <414406.c3017173589@nixpkgs.nixlore.dev>
In-Reply-To: <414406@nixpkgs.nixlore.dev>
References: <414406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414406#issuecomment-3017173589
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414406`
Commit: `b62037b798fe29dc8ef1bcc7323682bb25e09506`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- packj
- packj.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

  :white_check_mark: 8 packages built:

- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.python-gitlab
- python312Packages.python-gitlab.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist

---

Error logs: `aarch64-darwin`

python312Packages.datalad-next
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ifbh632xp37z134gyw696krdvqc3yjv9-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l27d5l9xf6rp4vyc6s2fwi2bdcyzkh74-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l27d5l9xf6rp4vyc6s2fwi2bdcyzkh74-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/l27d5l9xf6rp4vyc6s2fwi2bdcyzkh74-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/l27d5l9xf6rp4vyc6s2fwi2bdcyzkh74-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/private/tmp/nix-build-python3.12-datalad-next-1.5.0.drv-0/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/l27d5l9xf6rp4vyc6s2fwi2bdcyzkh74-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.datalad-next
<pre>  File "/nix/store/dms3bgya5yjgs7xy30c1yxbvg4fnikfb-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/private/tmp/nix-build-python3.13-datalad-next-1.5.0.drv-0/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
