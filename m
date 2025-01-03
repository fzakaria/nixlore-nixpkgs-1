From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.catboost
Date: Fri, 03 Jan 2025 20:48:02 +0000
Message-ID: <370716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370716
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build python3Packages.catboost

## Build log

Build Log
```
catboost> building '/nix/store/wx5ql6k3hllcj5a7y7454c72d4rw00bf-python3.12-catboost-1.2.7.drv'
catboost> Sourcing python-remove-tests-dir-hook
catboost> Sourcing python-catch-conflicts-hook.sh
catboost> Sourcing python-remove-bin-bytecode-hook.sh
catboost> Sourcing pypa-build-hook
catboost> Sourcing python-runtime-deps-check-hook
catboost> Using pythonRuntimeDepsCheckHook
catboost> Sourcing pypa-install-hook
catboost> Using pypaInstallPhase
catboost> Sourcing python-imports-check-hook.sh
catboost> Using pythonImportsCheckPhase
catboost> Sourcing python-namespaces-hook
catboost> Sourcing python-catch-conflicts-hook.sh
catboost> Running phase: unpackPhase
catboost> unpacking source archive /nix/store/ppfh9lks0maqkvc0mpjrv7hi79xfch4x-source
catboost> source root is source/catboost/python-package
catboost> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/catboost/python-package/ut/small/test_utils.py
catboost> Running phase: patchPhase
catboost> Running phase: updateAutotoolsGnuConfigScriptsPhase
catboost> Running phase: configurePhase
catboost> no configure script, doing nothing
catboost> Running phase: buildPhase
catboost> /nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/__init__.py:94: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
catboost> !!
catboost> 
catboost>         ********************************************************************************
catboost>         Requirements should be satisfied by a PEP 517 installer.
catboost>         If you are using pip, you can try `pip install --use-pep517`.
catboost>         ********************************************************************************
catboost> 
catboost> !!
catboost>   dist.fetch_build_eggs(dist.setup_requires)
catboost> running bdist_wheel
catboost> /build/source/catboost/python-package/setup.py:669: SetuptoolsDeprecationWarning: setup.py install is deprecated.
catboost> !!
catboost> 
catboost>         ********************************************************************************
catboost>         Please avoid running ``setup.py`` directly.
catboost>         Instead, use pypa/build, pypa/installer or other
catboost>         standards-based tools.
catboost> 
catboost>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
catboost>         ********************************************************************************
catboost> 
catboost> !!
catboost>   _install.initialize_options(self)
catboost> running build
catboost> running build_py
catboost> creating build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/version.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/__init__.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/core.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/dev_utils.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/datasets.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/text_processing.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/metrics.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/carry.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/monoforest.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/utils.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> copying catboost/plot_helpers.py -> build/lib.linux-x86_64-cpython-312/catboost
catboost> creating build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/catboost_evaluation.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/_fold_models_handler.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/factor_utils.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/_fold_storage.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/log_config.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/execution_case.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/evaluation_result.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/_readers.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/utils.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/__init__.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/_fold_model.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> copying catboost/eval/_splitter.py -> build/lib.linux-x86_64-cpython-312/catboost/eval
catboost> creating build/lib.linux-x86_64-cpython-312/catboost/widget
catboost> copying catboost/widget/callbacks.py -> build/lib.linux-x86_64-cpython-312/catboost/widget
catboost> copying catboost/widget/__init__.py -> build/lib.linux-x86_64-cpython-312/catboost/widget
catboost> copying catboost/widget/metrics_plotter.py -> build/lib.linux-x86_64-cpython-312/catboost/widget
catboost> copying catboost/widget/ipythonwidget.py -> build/lib.linux-x86_64-cpython-312/catboost/widget
catboost> running build_ext
catboost> copying /nix/store/2f3m352q3z73qwa2prhqdhkkil703wj9-catboost-1.2.7-dev/catboost/python-package/catboost/lib_catboost.so -> build/lib.linux-x86_64-cpython-312/catboost/_catboost.so
catboost> installing to build/bdist.linux-x86_64/wheel
catboost> running install
catboost> running install_lib
catboost> creating build/bdist.linux-x86_64/wheel
catboost> creating build/bdist.linux-x86_64/wheel/catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/version.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/utils.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/text_processing.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/__init__.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/plot_helpers.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/monoforest.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/carry.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/core.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/_catboost.so -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/metrics.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/datasets.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/dev_utils.py -> build/bdist.linux-x86_64/wheel/./catboost
catboost> creating build/bdist.linux-x86_64/wheel/catboost/widget
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/widget/metrics_plotter.py -> build/bdist.linux-x86_64/wheel/./catboost/widget
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/widget/__init__.py -> build/bdist.linux-x86_64/wheel/./catboost/widget
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/widget/ipythonwidget.py -> build/bdist.linux-x86_64/wheel/./catboost/widget
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/widget/callbacks.py -> build/bdist.linux-x86_64/wheel/./catboost/widget
catboost> creating build/bdist.linux-x86_64/wheel/catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/_fold_models_handler.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/log_config.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/execution_case.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/__init__.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/evaluation_result.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/_readers.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/catboost_evaluation.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/_fold_storage.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/_fold_model.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/_splitter.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/utils.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> copying build/lib.linux-x86_64-cpython-312/catboost/eval/factor_utils.py -> build/bdist.linux-x86_64/wheel/./catboost/eval
catboost> running install_egg_info
catboost> running egg_info
catboost> creating catboost.egg-info
catboost> writing catboost.egg-info/PKG-INFO
catboost> writing dependency_links to catboost.egg-info/dependency_links.txt
catboost> writing requirements to catboost.egg-info/requires.txt
catboost> writing top-level names to catboost.egg-info/top_level.txt
catboost> writing manifest file 'catboost.egg-info/SOURCES.txt'
catboost> reading manifest file 'catboost.egg-info/SOURCES.txt'
catboost> writing manifest file 'catboost.egg-info/SOURCES.txt'
catboost> Copying catboost.egg-info to build/bdist.linux-x86_64/wheel/./catboost-1.2.7-py3.12.egg-info
catboost> creating build/bdist.linux-x86_64/wheel/catboost-1.2.7.dist-info/WHEEL
catboost> creating 'dist/catboost-1.2.7-cp312-cp312-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
catboost> adding 'catboost/__init__.py'
catboost> adding 'catboost/_catboost.so'
catboost> adding 'catboost/carry.py'
catboost> adding 'catboost/core.py'
catboost> adding 'catboost/datasets.py'
catboost> adding 'catboost/dev_utils.py'
catboost> adding 'catboost/metrics.py'
catboost> adding 'catboost/monoforest.py'
catboost> adding 'catboost/plot_helpers.py'
catboost> adding 'catboost/text_processing.py'
catboost> adding 'catboost/utils.py'
catboost> adding 'catboost/version.py'
catboost> adding 'catboost/eval/__init__.py'
catboost> adding 'catboost/eval/_fold_model.py'
catboost> adding 'catboost/eval/_fold_models_handler.py'
catboost> adding 'catboost/eval/_fold_storage.py'
catboost> adding 'catboost/eval/_readers.py'
catboost> adding 'catboost/eval/_splitter.py'
catboost> adding 'catboost/eval/catboost_evaluation.py'
catboost> adding 'catboost/eval/evaluation_result.py'
catboost> adding 'catboost/eval/execution_case.py'
catboost> adding 'catboost/eval/factor_utils.py'
catboost> adding 'catboost/eval/log_config.py'
catboost> adding 'catboost/eval/utils.py'
catboost> adding 'catboost/widget/__init__.py'
catboost> adding 'catboost/widget/callbacks.py'
catboost> adding 'catboost/widget/ipythonwidget.py'
catboost> adding 'catboost/widget/metrics_plotter.py'
catboost> adding 'catboost-1.2.7.dist-info/METADATA'
catboost> adding 'catboost-1.2.7.dist-info/WHEEL'
catboost> adding 'catboost-1.2.7.dist-info/top_level.txt'
catboost> adding 'catboost-1.2.7.dist-info/RECORD'
catboost> removing build/bdist.linux-x86_64/wheel
catboost> Running phase: pythonRuntimeDepsCheckHook
catboost> Executing pythonRuntimeDepsCheck
catboost> Checking runtime dependencies for catboost-1.2.7-cp312-cp312-linux_x86_64.whl
catboost>   - numpy<2.0,>=1.16.0 not satisfied by version 2.2.0
```
## Additional context
The rabbit hole is much deeper than you are thinking.

## Metadata

## Notify maintainers
@PlushBeaver @natsukium

From git blame
@mweinelt  @adam248

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370716
