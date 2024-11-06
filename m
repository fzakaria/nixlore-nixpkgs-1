From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphlan: init at 0-unstable-2024-08-07
Date: Wed, 06 Nov 2024 20:33:45 +0000
Message-ID: <340256.r2419366167@nixpkgs.nixlore.dev>
In-Reply-To: <340256@nixpkgs.nixlore.dev>
References: <340256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340256#pullrequestreview-2419366167
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of dependency fails
```
Traceback (most recent call last):
  File "/nix/store/jp89nfs6bnzx10w958w44qz2j8qxxbic-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
  File "/nix/store/jp89nfs6bnzx10w958w44qz2j8qxxbic-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jp89nfs6bnzx10w958w44qz2j8qxxbic-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/isl9cifh5l9g7haxb7b2vd8dy0pr0x7x-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 332, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/isl9cifh5l9g7haxb7b2vd8dy0pr0x7x-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 302, in _get_build_requires
    self.run_setup()
  File "/nix/store/isl9cifh5l9g7haxb7b2vd8dy0pr0x7x-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 503, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/isl9cifh5l9g7haxb7b2vd8dy0pr0x7x-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 318, in run_setup
    exec(code, locals())
  File "<string>", line 42, in <module>
  File "<string>", line 42, in <genexpr>
ValueError: invalid literal for int() with base 10: 'post0'

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
