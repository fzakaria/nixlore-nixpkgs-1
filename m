From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.biopython
Date: Mon, 04 Nov 2024 12:49:36 +0000
Message-ID: <353639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353639
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs/master#python3.pkgs.biopython -L`

### Build log
```
python3.12-biopython> Sourcing python-remove-tests-dir-hook
python3.12-biopython> Sourcing python-catch-conflicts-hook.sh
python3.12-biopython> Sourcing python-remove-bin-bytecode-hook.sh
python3.12-biopython> Sourcing pypa-build-hook
python3.12-biopython> Using pypaBuildPhase
python3.12-biopython> Sourcing python-runtime-deps-check-hook
python3.12-biopython> Using pythonRuntimeDepsCheckHook
python3.12-biopython> Sourcing pypa-install-hook
python3.12-biopython> Using pypaInstallPhase
python3.12-biopython> Sourcing python-imports-check-hook.sh
python3.12-biopython> Using pythonImportsCheckPhase
python3.12-biopython> Sourcing python-namespaces-hook
python3.12-biopython> Sourcing python-catch-conflicts-hook.sh
python3.12-biopython> Running phase: unpackPhase
python3.12-biopython> unpacking source archive /nix/store/qvivfb70d0h59rv2gxbz3cb201wzpppa-source
python3.12-biopython> source root is source
python3.12-biopython> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.py
python3.12-biopython> Running phase: patchPhase
python3.12-biopython> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.12-biopython> Running phase: configurePhase
python3.12-biopython> no configure script, doing nothing
python3.12-biopython> Running phase: buildPhase
python3.12-biopython> Executing pypaBuildPhase
python3.12-biopython> Creating a wheel...
python3.12-biopython> * Getting build dependencies for wheel...
python3.12-biopython> Traceback (most recent call last):
python3.12-biopython>   File "/nix/store/0xhx8c69s82819wx8jw0ddbd2ad83s0s-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
python3.12-biopython>     main()
python3.12-biopython>   File "/nix/store/0xhx8c69s82819wx8jw0ddbd2ad83s0s-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
python3.12-biopython>     json_out["return_val"] = hook(**hook_input["kwargs"])
python3.12-biopython>                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-biopython>   File "/nix/store/0xhx8c69s82819wx8jw0ddbd2ad83s0s-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
python3.12-biopython>     return hook(config_settings)
python3.12-biopython>            ^^^^^^^^^^^^^^^^^^^^^
python3.12-biopython>   File "/nix/store/nxgx33hs40fc9qrrn3y9g4wv0db8pmhy-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 332, in get_requires_for_build_wheel
python3.12-biopython>     return self._get_build_requires(config_settings, requirements=[])
python3.12-biopython>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-biopython>   File "/nix/store/nxgx33hs40fc9qrrn3y9g4wv0db8pmhy-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 302, in _get_build_requires
python3.12-biopython>     self.run_setup()
python3.12-biopython>   File "/nix/store/nxgx33hs40fc9qrrn3y9g4wv0db8pmhy-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 503, in run_setup
python3.12-biopython>     super().run_setup(setup_script=setup_script)
python3.12-biopython>   File "/nix/store/nxgx33hs40fc9qrrn3y9g4wv0db8pmhy-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 318, in run_setup
python3.12-biopython>     exec(code, locals())
python3.12-biopython>   File "<string>", line 42, in <module>
python3.12-biopython>   File "<string>", line 42, in <genexpr>
python3.12-biopython> ValueError: invalid literal for int() with base 10: 'post0'
python3.12-biopython> ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@luispedro

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241012.a3f9ad6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(phillip): `"nixpkgs"`
 - nixpkgs: `/home/phillip/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353639
