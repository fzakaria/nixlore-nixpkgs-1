From: "felipelalli" <felipelalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yrd
Date: Sat, 28 Sep 2024 05:32:39 +0000
Message-ID: <345025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345025
X-GitHub-Login: felipelalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
~$ nix-shell -p yrd
this derivation will be built:
  /nix/store/rngqn3pbcqndjk59b3jlqm0gcmc0c9k6-yrd-0.5.3.drv
building '/nix/store/rngqn3pbcqndjk59b3jlqm0gcmc0c9k6-yrd-0.5.3.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Running phase: unpackPhase
unpacking source archive /nix/store/ybzhsfqvrfqxcs5n2lcl3iysh8397x58-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yrd/xcjdns.py
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/yrd
copying yrd/utils.py -> build/lib/yrd
copying yrd/peer.py -> build/lib/yrd
copying yrd/core.py -> build/lib/yrd
copying yrd/__init__.py -> build/lib/yrd
copying yrd/tests.py -> build/lib/yrd
copying yrd/top.py -> build/lib/yrd
copying yrd/arg.py -> build/lib/yrd
copying yrd/const.py -> build/lib/yrd
copying yrd/xcjdns.py -> build/lib/yrd
copying yrd/start.py -> build/lib/yrd
creating build/lib/yrd/cjdns
copying yrd/cjdns/cjdns.py -> build/lib/yrd/cjdns
copying yrd/cjdns/__init__.py -> build/lib/yrd/cjdns
copying yrd/cjdns/bencode.py -> build/lib/yrd/cjdns
/nix/store/9c7pgdvss8q15lxc4dsvz2xsz5m9kfgf-python3.11-setuptools-69.5.1/lib/python3.11/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/utils.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/peer.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/core.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/__init__.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/tests.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/top.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/arg.py -> build/bdist.linux-x86_64/wheel/yrd
creating build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/cjdns.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/__init__.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/bencode.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/const.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/xcjdns.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/start.py -> build/bdist.linux-x86_64/wheel/yrd
running install_egg_info
running egg_info
creating yrd.egg-info
writing yrd.egg-info/PKG-INFO
writing dependency_links to yrd.egg-info/dependency_links.txt
writing entry points to yrd.egg-info/entry_points.txt
writing top-level names to yrd.egg-info/top_level.txt
writing manifest file 'yrd.egg-info/SOURCES.txt'
reading manifest file 'yrd.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'yrd.egg-info/SOURCES.txt'
Copying yrd.egg-info to build/bdist.linux-x86_64/wheel/yrd-0.5.3-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/yrd-0.5.3.dist-info/WHEEL
creating 'dist/yrd-0.5.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'yrd/__init__.py'
adding 'yrd/arg.py'
adding 'yrd/const.py'
adding 'yrd/core.py'
adding 'yrd/peer.py'
adding 'yrd/start.py'
adding 'yrd/tests.py'
adding 'yrd/top.py'
adding 'yrd/utils.py'
adding 'yrd/xcjdns.py'
adding 'yrd/cjdns/__init__.py'
adding 'yrd/cjdns/bencode.py'
adding 'yrd/cjdns/cjdns.py'
adding 'yrd-0.5.3.dist-info/LICENSE'
adding 'yrd-0.5.3.dist-info/METADATA'
adding 'yrd-0.5.3.dist-info/WHEEL'
adding 'yrd-0.5.3.dist-info/entry_points.txt'
adding 'yrd-0.5.3.dist-info/top_level.txt'
adding 'yrd-0.5.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed yrd-0.5.3-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3
checking for references to /build/ in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3...
patching script interpreter paths in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3
stripping (with command strip and flags -S -p) in  /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/lib /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist
checking for references to /build/ in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist...
patching script interpreter paths in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist
Rewriting #!/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/bin/python3.11 to #!/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9
wrapping `/nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/bin/yrd'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Failure: ArgumentNameMappingError (mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about) ... ERROR

======================================================================
ERROR: Failure: ArgumentNameMappingError (mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 439, in set_default_command
    parser_add_argument_specs = _merge_inferred_and_declared_args(
                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 572, in _merge_inferred_and_declared_args
    raise ArgumentNameMappingError(
argh.assembling.ArgumentNameMappingError: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/loader.py", line 416, in loadTestsFromName
    module = self.importer.importFromPath(
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/lib/python3.11/imp.py", line 245, in load_module
    return load_package(name, filename)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/lib/python3.11/imp.py", line 217, in load_package
    return _load(spec)
           ^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 721, in _load
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/build/source/yrd/__init__.py", line 8, in <module>
    parser.add_commands(start.cmd + core.cmd)
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/helpers.py", line 47, in add_commands
    return add_commands(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 685, in add_commands
    set_default_command(
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 445, in set_default_command
    raise ArgumentNameMappingError(f"{function.__name__}: {exc}") from exc
argh.assembling.ArgumentNameMappingError: mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about

----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
error: builder for '/nix/store/rngqn3pbcqndjk59b3jlqm0gcmc0c9k6-yrd-0.5.3.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 685, in add_commands
       >     set_default_command(
       >   File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 445, in set_default_command
       >     raise ArgumentNameMappingError(f"{function.__name__}: {exc}") from exc
       > argh.assembling.ArgumentNameMappingError: mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about
       >
       > ----------------------------------------------------------------------
       > Ran 1 test in 0.001s
       >
       > FAILED (errors=1)
       For full logs, run 'nix log /nix/store/rngqn3pbcqndjk59b3jlqm0gcmc0c9k6-yrd-0.5.3.drv'.
```
### Full log (nix log xpto)
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ybzhsfqvrfqxcs5n2lcl3iysh8397x58-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yrd/xcjdns.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/yrd
copying yrd/utils.py -> build/lib/yrd
copying yrd/peer.py -> build/lib/yrd
copying yrd/core.py -> build/lib/yrd
copying yrd/__init__.py -> build/lib/yrd
copying yrd/tests.py -> build/lib/yrd
copying yrd/top.py -> build/lib/yrd
copying yrd/arg.py -> build/lib/yrd
copying yrd/const.py -> build/lib/yrd
copying yrd/xcjdns.py -> build/lib/yrd
copying yrd/start.py -> build/lib/yrd
creating build/lib/yrd/cjdns
copying yrd/cjdns/cjdns.py -> build/lib/yrd/cjdns
copying yrd/cjdns/__init__.py -> build/lib/yrd/cjdns
copying yrd/cjdns/bencode.py -> build/lib/yrd/cjdns
/nix/store/9c7pgdvss8q15lxc4dsvz2xsz5m9kfgf-python3.11-setuptools-69.5.1/lib/python3.11/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/utils.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/peer.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/core.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/__init__.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/tests.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/top.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/arg.py -> build/bdist.linux-x86_64/wheel/yrd
creating build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/cjdns.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/__init__.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/cjdns/bencode.py -> build/bdist.linux-x86_64/wheel/yrd/cjdns
copying build/lib/yrd/const.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/xcjdns.py -> build/bdist.linux-x86_64/wheel/yrd
copying build/lib/yrd/start.py -> build/bdist.linux-x86_64/wheel/yrd
running install_egg_info
running egg_info
creating yrd.egg-info
writing yrd.egg-info/PKG-INFO
writing dependency_links to yrd.egg-info/dependency_links.txt
writing entry points to yrd.egg-info/entry_points.txt
writing top-level names to yrd.egg-info/top_level.txt
writing manifest file 'yrd.egg-info/SOURCES.txt'
reading manifest file 'yrd.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'yrd.egg-info/SOURCES.txt'
Copying yrd.egg-info to build/bdist.linux-x86_64/wheel/yrd-0.5.3-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/yrd-0.5.3.dist-info/WHEEL
creating 'dist/yrd-0.5.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'yrd/__init__.py'
adding 'yrd/arg.py'
adding 'yrd/const.py'
adding 'yrd/core.py'
adding 'yrd/peer.py'
adding 'yrd/start.py'
adding 'yrd/tests.py'
adding 'yrd/top.py'
adding 'yrd/utils.py'
adding 'yrd/xcjdns.py'
adding 'yrd/cjdns/__init__.py'
adding 'yrd/cjdns/bencode.py'
adding 'yrd/cjdns/cjdns.py'
adding 'yrd-0.5.3.dist-info/LICENSE'
adding 'yrd-0.5.3.dist-info/METADATA'
adding 'yrd-0.5.3.dist-info/WHEEL'
adding 'yrd-0.5.3.dist-info/entry_points.txt'
adding 'yrd-0.5.3.dist-info/top_level.txt'
adding 'yrd-0.5.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed yrd-0.5.3-py3-none-any.whl
Finished executing pypaInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3
checking for references to /build/ in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3...
patching script interpreter paths in /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3
stripping (with command strip and flags -S -p) in  /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/lib /nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist
checking for references to /build/ in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist...
patching script interpreter paths in /nix/store/y8cjjafwp0dbgyghxpyjv5d80dm8kbbk-yrd-0.5.3-dist
Rewriting #!/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/bin/python3.11 to #!/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9
wrapping `/nix/store/2l034g7ll7ypjbzab05m1bzsi4fgiksj-yrd-0.5.3/bin/yrd'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
Failure: ArgumentNameMappingError (mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about) ... ERROR

======================================================================
ERROR: Failure: ArgumentNameMappingError (mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 439, in set_default_command
    parser_add_argument_specs = _merge_inferred_and_declared_args(
                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 572, in _merge_inferred_and_declared_args
    raise ArgumentNameMappingError(
argh.assembling.ArgumentNameMappingError: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/loader.py", line 416, in loadTestsFromName
    module = self.importer.importFromPath(
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fwdzf31q6wxdncnfis0lq2qiv1kxlnl6-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/lib/python3.11/imp.py", line 245, in load_module
    return load_package(name, filename)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h723hb9m43lybmvfxkk6n7j4v664qy7b-python3-3.11.9/lib/python3.11/imp.py", line 217, in load_package
    return _load(spec)
           ^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 721, in _load
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/build/source/yrd/__init__.py", line 8, in <module>
    parser.add_commands(start.cmd + core.cmd)
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/helpers.py", line 47, in add_commands
    return add_commands(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 685, in add_commands
    set_default_command(
  File "/nix/store/dnx6mclyn7gmkvdkjlz01gd3b2f4ig4g-python3.11-argh-0.31.2/lib/python3.11/site-packages/argh/assembling.py", line 445, in set_default_command
    raise ArgumentNameMappingError(f"{function.__name__}: {exc}") from exc
argh.assembling.ArgumentNameMappingError: mon: argument -@ does not fit function signature: --level/-l, -f/--file, --line/-n, -a/--about

----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
```
### Notify maintainers

@akru

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~$ nix-shell -p nix-info --run "nix-info -m"
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5287.759537f06e69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345025
