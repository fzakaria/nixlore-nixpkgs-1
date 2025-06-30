From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.sphinx-bootstrap-theme: init at 0.8.1
Date: Mon, 30 Jun 2025 01:07:52 +0000
Message-ID: <421149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421149
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# python3.pkgs.sphinx-bootstrap-theme: init at 0.8.1
```
python3.pkgs.sphinx-bootstrap-theme: init at 0.8.1
```
## Build info of packages affected directly
### python3.pkgs.sphinx-bootstrap-theme

content of python3.pkgs.sphinx-bootstrap-theme.dist
```
/nix/store/m4ry3f1rq573hg1cd879zws3cr788i26-python3.13-sphinx-bootstrap-theme-0.8.1-dist
└── sphinx_bootstrap_theme-0.8.1-py2.py3-none-any.whl

1 directory, 1 file
```
content of python3.pkgs.sphinx-bootstrap-theme.out
```
/nix/store/9gbp7r935rhkza3l2phf3ffr21g5zip0-python3.13-sphinx-bootstrap-theme-0.8.1
├── lib
│   └── python3.13
│       └── site-packages
│           ├── sphinx_bootstrap_theme
│           │   ├── __init__.py
│           │   ├── __pycache__
│           │   │   ├── __init__.cpython-313.opt-1.pyc
│           │   │   └── __init__.cpython-313.pyc
│           │   └── bootstrap
│           │       ├── globaltoc.html
│           │       ├── layout.html
│           │       ├── localtoc.html
│           │       ├── navbar-2.html
│           │       ├── navbar.html
│           │       ├── navbarsearchbox.html
│           │       ├── navbartoc.html
│           │       ├── relations.html
│           │       ├── search.html
│           │       ├── searchbox.html
│           │       ├── searchresults.html
│           │       ├── sourcelink.html
│           │       ├── static
│           │       │   ├── bootstrap-2.3.2
│           │       │   │   ├── css
│           │       │   │   │   ├── bootstrap-responsive.css
│           │       │   │   │   ├── bootstrap-responsive.min.css
│           │       │   │   │   ├── bootstrap.css
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── img
│           │       │   │   │   ├── glyphicons-halflings-white.png
│           │       │   │   │   └── glyphicons-halflings.png
│           │       │   │   └── js
│           │       │   │       ├── bootstrap.js
│           │       │   │       └── bootstrap.min.js
│           │       │   ├── bootstrap-3.4.1
│           │       │   │   ├── css
│           │       │   │   │   ├── bootstrap-theme.css
│           │       │   │   │   ├── bootstrap-theme.css.map
│           │       │   │   │   ├── bootstrap-theme.min.css
│           │       │   │   │   ├── bootstrap-theme.min.css.map
│           │       │   │   │   ├── bootstrap.css
│           │       │   │   │   ├── bootstrap.css.map
│           │       │   │   │   ├── bootstrap.min.css
│           │       │   │   │   └── bootstrap.min.css.map
│           │       │   │   ├── fonts
│           │       │   │   │   ├── glyphicons-halflings-regular.eot
│           │       │   │   │   ├── glyphicons-halflings-regular.svg
│           │       │   │   │   ├── glyphicons-halflings-regular.ttf
│           │       │   │   │   ├── glyphicons-halflings-regular.woff
│           │       │   │   │   └── glyphicons-halflings-regular.woff2
│           │       │   │   └── js
│           │       │   │       ├── bootstrap.js
│           │       │   │       ├── bootstrap.min.js
│           │       │   │       └── npm.js
│           │       │   ├── bootstrap-sphinx.css_t
│           │       │   ├── bootstrap-sphinx.js_t
│           │       │   ├── bootswatch-2.3.2
│           │       │   │   ├── amelia
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── cerulean
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── cosmo
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── cyborg
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── flatly
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── img
│           │       │   │   │   ├── glyphicons-halflings-white.png
│           │       │   │   │   └── glyphicons-halflings.png
│           │       │   │   ├── journal
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── readable
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── simplex
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── slate
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── spacelab
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── spruce
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── superhero
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   └── united
│           │       │   │       └── bootstrap.min.css
│           │       │   ├── bootswatch-3.4.1
│           │       │   │   ├── cerulean
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── cosmo
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── cyborg
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── darkly
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── flatly
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── fonts
│           │       │   │   │   ├── glyphicons-halflings-regular.eot
│           │       │   │   │   ├── glyphicons-halflings-regular.svg
│           │       │   │   │   ├── glyphicons-halflings-regular.ttf
│           │       │   │   │   ├── glyphicons-halflings-regular.woff
│           │       │   │   │   └── glyphicons-halflings-regular.woff2
│           │       │   │   ├── journal
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── lumen
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── paper
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── readable
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── sandstone
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── simplex
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── slate
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── spacelab
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── superhero
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   ├── united
│           │       │   │   │   └── bootstrap.min.css
│           │       │   │   └── yeti
│           │       │   │       └── bootstrap.min.css
│           │       │   └── js
│           │       │       ├── jquery-1.12.4.min.js
│           │       │       └── jquery-fix.js
│           │       └── theme.conf
│           └── sphinx_bootstrap_theme-0.8.1.dist-info
│               ├── METADATA
│               ├── RECORD
│               ├── WHEEL
│               ├── entry_points.txt
│               ├── licenses
│               │   └── LICENSE.txt
│               └── top_level.txt
└── nix-support
    └── propagated-build-inputs

53 directories, 87 files
```
build log of python3.pkgs.sphinx-bootstrap-theme
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ri4pdisgw03dn3mnym8a49f6pgflv7i7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
* Building wheel...
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:135: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
!!

        ********************************************************************************
        With Python 2.7 end-of-life, support for building universal wheels
        (i.e., wheels that support both Python 2 and Python 3)
        is being obviated.
        Please discontinue using this option, or if you still need it,
        file an issue with pypa/setuptools describing your use case.

        By 2025-Aug-30, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.
        ********************************************************************************

!!
  self.finalize_options()
running build
running build_py
creating build/lib/sphinx_bootstrap_theme
copying sphinx_bootstrap_theme/__init__.py -> build/lib/sphinx_bootstrap_theme
running egg_info
creating sphinx_bootstrap_theme.egg-info
writing sphinx_bootstrap_theme.egg-info/PKG-INFO
writing dependency_links to sphinx_bootstrap_theme.egg-info/dependency_links.txt
writing entry points to sphinx_bootstrap_theme.egg-info/entry_points.txt
writing top-level names to sphinx_bootstrap_theme.egg-info/top_level.txt
writing manifest file 'sphinx_bootstrap_theme.egg-info/SOURCES.txt'
reading manifest file 'sphinx_bootstrap_theme.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*' found under directory 'bootstrap'
warning: no previously-included files matching '.DS_Store' found anywhere in distribution
warning: no previously-included files matching '*.pyc' found anywhere in distribution
warning: no previously-included files found matching 'bootstrap'
warning: no previously-included files found matching 'demo'
warning: no previously-included files found matching 'fabfile.py'
adding license file 'LICENSE.txt'
writing manifest file 'sphinx_bootstrap_theme.egg-info/SOURCES.txt'
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'sphinx_bootstrap_theme.bootstrap.static' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'sphinx_bootstrap_theme.bootstrap.static' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'sphinx_bootstrap_theme.bootstrap.static' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'sphinx_bootstrap_theme.bootstrap.static' to be distributed and are
        already explicitly excluding 'sphinx_bootstrap_theme.bootstrap.static' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'sphinx_bootstrap_theme.bootstrap.static.js' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'sphinx_bootstrap_theme.bootstrap.static.js' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'sphinx_bootstrap_theme.bootstrap.static.js' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'sphinx_bootstrap_theme.bootstrap.static.js' to be distributed and are
        already explicitly excluding 'sphinx_bootstrap_theme.bootstrap.static.js' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
creating build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/globaltoc.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/layout.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/localtoc.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/navbar-2.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/navbar.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/navbarsearchbox.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/navbartoc.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/relations.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/search.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/searchbox.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/searchresults.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/sourcelink.html -> build/lib/sphinx_bootstrap_theme/bootstrap
copying sphinx_bootstrap_theme/bootstrap/theme.conf -> build/lib/sphinx_bootstrap_theme/bootstrap
creating build/lib/sphinx_bootstrap_theme/bootstrap/static
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.css_t -> build/lib/sphinx_bootstrap_theme/bootstrap/static
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.js_t -> build/lib/sphinx_bootstrap_theme/bootstrap/static
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings-white.png -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings.png -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.min.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css.map -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css.map -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css.map -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css.map -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.eot -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.svg -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.ttf -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff2 -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.min.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/npm.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings-white.png -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings.png -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.eot -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.svg -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.ttf -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff2 -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti
copying sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti/bootstrap.min.css -> build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti
creating build/lib/sphinx_bootstrap_theme/bootstrap/static/js
copying sphinx_bootstrap_theme/bootstrap/static/js/jquery-1.12.4.min.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/js
copying sphinx_bootstrap_theme/bootstrap/static/js/jquery-fix.js -> build/lib/sphinx_bootstrap_theme/bootstrap/static/js
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/js/jquery-fix.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/js/jquery-1.12.4.min.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/js
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff2 -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.ttf -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.svg -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.eot -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings.png -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings-white.png -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/npm.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.min.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff2 -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.ttf -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.svg -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.eot -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css.map -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css.map -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css.map -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css.map -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.min.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.js -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings.png -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings-white.png -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.min.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.css -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.js_t -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static
copying build/lib/sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.css_t -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap/static
copying build/lib/sphinx_bootstrap_theme/bootstrap/theme.conf -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/sourcelink.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/searchresults.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/searchbox.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/search.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/relations.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/navbartoc.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/navbarsearchbox.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/navbar.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/navbar-2.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/localtoc.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/layout.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/bootstrap/globaltoc.html -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme/bootstrap
copying build/lib/sphinx_bootstrap_theme/__init__.py -> build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme
running install_egg_info
Copying sphinx_bootstrap_theme.egg-info to build/bdist.linux-x86_64/wheel/./sphinx_bootstrap_theme-0.8.1-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/sphinx_bootstrap_theme-0.8.1.dist-info/WHEEL
creating '/build/source/dist/.tmp-ty8f9361/sphinx_bootstrap_theme-0.8.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'sphinx_bootstrap_theme/__init__.py'
adding 'sphinx_bootstrap_theme/bootstrap/globaltoc.html'
adding 'sphinx_bootstrap_theme/bootstrap/layout.html'
adding 'sphinx_bootstrap_theme/bootstrap/localtoc.html'
adding 'sphinx_bootstrap_theme/bootstrap/navbar-2.html'
adding 'sphinx_bootstrap_theme/bootstrap/navbar.html'
adding 'sphinx_bootstrap_theme/bootstrap/navbarsearchbox.html'
adding 'sphinx_bootstrap_theme/bootstrap/navbartoc.html'
adding 'sphinx_bootstrap_theme/bootstrap/relations.html'
adding 'sphinx_bootstrap_theme/bootstrap/search.html'
adding 'sphinx_bootstrap_theme/bootstrap/searchbox.html'
adding 'sphinx_bootstrap_theme/bootstrap/searchresults.html'
adding 'sphinx_bootstrap_theme/bootstrap/sourcelink.html'
adding 'sphinx_bootstrap_theme/bootstrap/theme.conf'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.css_t'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-sphinx.js_t'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap-responsive.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/css/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings-white.png'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/img/glyphicons-halflings.png'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-2.3.2/js/bootstrap.min.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.css.map'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap-theme.min.css.map'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.css.map'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/css/bootstrap.min.css.map'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.eot'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.svg'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.ttf'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/fonts/glyphicons-halflings-regular.woff2'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/bootstrap.min.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootstrap-3.4.1/js/npm.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/amelia/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cerulean/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cosmo/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/cyborg/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/flatly/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings-white.png'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/img/glyphicons-halflings.png'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/journal/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/readable/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/simplex/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/slate/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spacelab/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/spruce/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/superhero/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-2.3.2/united/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cerulean/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cosmo/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/cyborg/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/darkly/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/flatly/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.eot'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.svg'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.ttf'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/fonts/glyphicons-halflings-regular.woff2'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/journal/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/lumen/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/paper/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/readable/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/sandstone/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/simplex/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/slate/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/spacelab/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/superhero/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/united/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/bootswatch-3.4.1/yeti/bootstrap.min.css'
adding 'sphinx_bootstrap_theme/bootstrap/static/js/jquery-1.12.4.min.js'
adding 'sphinx_bootstrap_theme/bootstrap/static/js/jquery-fix.js'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/licenses/LICENSE.txt'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/METADATA'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/WHEEL'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/entry_points.txt'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/top_level.txt'
adding 'sphinx_bootstrap_theme-0.8.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built sphinx_bootstrap_theme-0.8.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_bootstrap_theme-0.8.1-py2.py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed sphinx_bootstrap_theme-0.8.1-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/9gbp7r935rhkza3l2phf3ffr21g5zip0-python3.13-sphinx-bootstrap-theme-0.8.1
checking for references to /build/ in /nix/store/9gbp7r935rhkza3l2phf3ffr21g5zip0-python3.13-sphinx-bootstrap-theme-0.8.1...
patching script interpreter paths in /nix/store/9gbp7r935rhkza3l2phf3ffr21g5zip0-python3.13-sphinx-bootstrap-theme-0.8.1
stripping (with command strip and flags -S -p) in  /nix/store/9gbp7r935rhkza3l2phf3ffr21g5zip0-python3.13-sphinx-bootstrap-theme-0.8.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/m4ry3f1rq573hg1cd879zws3cr788i26-python3.13-sphinx-bootstrap-theme-0.8.1-dist
checking for references to /build/ in /nix/store/m4ry3f1rq573hg1cd879zws3cr788i26-python3.13-sphinx-bootstrap-theme-0.8.1-dist...
patching script interpreter paths in /nix/store/m4ry3f1rq573hg1cd879zws3cr788i26-python3.13-sphinx-bootstrap-theme-0.8.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sphinx_bootstrap_theme
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421149
base-commit: 6342416d0948f14c09e275e5bb18453861fb2361
