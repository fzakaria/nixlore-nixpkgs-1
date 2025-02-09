From: "shouya" <shouya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: khal
Date: Sun, 09 Feb 2025 08:42:28 +0000
Message-ID: <380562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380562
X-GitHub-Login: shouya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs#khal`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287847867

### Relevant log output

```console
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/0rymc99ww1ilvahysw5aj4bk89knxp8l-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.11.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
/nix/store/awqs4f1vqa4z83rvngh58hncqhvafymm-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:270: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
WARNING setuptools_scm.pyproject_reading toml section missing 'pyproject.toml does not contain a tool.setuptools_scm section'
Traceback (most recent call last):
  File "/nix/store/pfizdn1l616v75xw84k95lx56310rd26-python3.12-setuptools-scm-8.1.0/lib/python3.12/site-packages/setuptools_scm/_integration/pyproject_reading.py", line 36, in read_pyproject
    section = defn.get("tool", {})[tool_name]
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
KeyError: 'setuptools_scm'
running bdist_wheel
running build
running build_py
creating build/lib/khal
copying khal/__init__.py -> build/lib/khal
copying khal/__main__.py -> build/lib/khal
copying khal/calendar_display.py -> build/lib/khal
copying khal/cli.py -> build/lib/khal
copying khal/configwizard.py -> build/lib/khal
copying khal/controllers.py -> build/lib/khal
copying khal/custom_types.py -> build/lib/khal
copying khal/exceptions.py -> build/lib/khal
copying khal/icalendar.py -> build/lib/khal
copying khal/parse_datetime.py -> build/lib/khal
copying khal/terminal.py -> build/lib/khal
copying khal/utils.py -> build/lib/khal
copying khal/version.py -> build/lib/khal
creating build/lib/khal/ui
copying khal/ui/__init__.py -> build/lib/khal/ui
copying khal/ui/base.py -> build/lib/khal/ui
copying khal/ui/calendarwidget.py -> build/lib/khal/ui
copying khal/ui/colors.py -> build/lib/khal/ui
copying khal/ui/editor.py -> build/lib/khal/ui
copying khal/ui/widgets.py -> build/lib/khal/ui
creating build/lib/khal/khalendar
copying khal/khalendar/__init__.py -> build/lib/khal/khalendar
copying khal/khalendar/backend.py -> build/lib/khal/khalendar
copying khal/khalendar/event.py -> build/lib/khal/khalendar
copying khal/khalendar/exceptions.py -> build/lib/khal/khalendar
copying khal/khalendar/khalendar.py -> build/lib/khal/khalendar
copying khal/khalendar/vdir.py -> build/lib/khal/khalendar
creating build/lib/khal/settings
copying khal/settings/__init__.py -> build/lib/khal/settings
copying khal/settings/exceptions.py -> build/lib/khal/settings
copying khal/settings/settings.py -> build/lib/khal/settings
copying khal/settings/utils.py -> build/lib/khal/settings
copying khal/settings/khal.spec -> build/lib/khal/settings
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/__init__.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/__main__.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/calendar_display.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/cli.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/configwizard.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/controllers.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/custom_types.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/exceptions.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/icalendar.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/parse_datetime.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/terminal.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/utils.py -> build/bdist.linux-x86_64/wheel/./khal
copying build/lib/khal/version.py -> build/bdist.linux-x86_64/wheel/./khal
creating build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/__init__.py -> build/bdist.linux-x86_64/wheel/./khal/ui
copying build/lib/khal/ui/base.py -> build/bdist.linux-x86_64/wheel/./khal/ui
copying build/lib/khal/ui/calendarwidget.py -> build/bdist.linux-x86_64/wheel/./khal/ui
copying build/lib/khal/ui/colors.py -> build/bdist.linux-x86_64/wheel/./khal/ui
copying build/lib/khal/ui/editor.py -> build/bdist.linux-x86_64/wheel/./khal/ui
copying build/lib/khal/ui/widgets.py -> build/bdist.linux-x86_64/wheel/./khal/ui
creating build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/__init__.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
copying build/lib/khal/khalendar/backend.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
copying build/lib/khal/khalendar/event.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
copying build/lib/khal/khalendar/exceptions.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
copying build/lib/khal/khalendar/khalendar.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
copying build/lib/khal/khalendar/vdir.py -> build/bdist.linux-x86_64/wheel/./khal/khalendar
creating build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/__init__.py -> build/bdist.linux-x86_64/wheel/./khal/settings
copying build/lib/khal/settings/exceptions.py -> build/bdist.linux-x86_64/wheel/./khal/settings
copying build/lib/khal/settings/settings.py -> build/bdist.linux-x86_64/wheel/./khal/settings
copying build/lib/khal/settings/utils.py -> build/bdist.linux-x86_64/wheel/./khal/settings
copying build/lib/khal/settings/khal.spec -> build/bdist.linux-x86_64/wheel/./khal/settings
running install_egg_info
running egg_info
creating khal.egg-info
writing khal.egg-info/PKG-INFO
writing dependency_links to khal.egg-info/dependency_links.txt
writing entry points to khal.egg-info/entry_points.txt
writing requirements to khal.egg-info/requires.txt
writing top-level names to khal.egg-info/top_level.txt
writing manifest file 'khal.egg-info/SOURCES.txt'
reading manifest file 'khal.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'CONTRIBUTING.txt'
adding license file 'COPYING'
adding license file 'AUTHORS.txt'
writing manifest file 'khal.egg-info/SOURCES.txt'
Copying khal.egg-info to build/bdist.linux-x86_64/wheel/./khal-0.11.3-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/khal-0.11.3.dist-info/WHEEL
creating '/build/source/dist/.tmp-km2lgko3/khal-0.11.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'khal/__init__.py'
adding 'khal/__main__.py'
adding 'khal/calendar_display.py'
adding 'khal/cli.py'
adding 'khal/configwizard.py'
adding 'khal/controllers.py'
adding 'khal/custom_types.py'
adding 'khal/exceptions.py'
adding 'khal/icalendar.py'
adding 'khal/parse_datetime.py'
adding 'khal/terminal.py'
adding 'khal/utils.py'
adding 'khal/version.py'
adding 'khal/khalendar/__init__.py'
adding 'khal/khalendar/backend.py'
adding 'khal/khalendar/event.py'
adding 'khal/khalendar/exceptions.py'
adding 'khal/khalendar/khalendar.py'
adding 'khal/khalendar/vdir.py'
adding 'khal/settings/__init__.py'
adding 'khal/settings/exceptions.py'
adding 'khal/settings/khal.spec'
adding 'khal/settings/settings.py'
adding 'khal/settings/utils.py'
adding 'khal/ui/__init__.py'
adding 'khal/ui/base.py'
adding 'khal/ui/calendarwidget.py'
adding 'khal/ui/colors.py'
adding 'khal/ui/editor.py'
adding 'khal/ui/widgets.py'
adding 'khal-0.11.3.dist-info/AUTHORS.txt'
adding 'khal-0.11.3.dist-info/COPYING'
adding 'khal-0.11.3.dist-info/METADATA'
adding 'khal-0.11.3.dist-info/WHEEL'
adding 'khal-0.11.3.dist-info/entry_points.txt'
adding 'khal-0.11.3.dist-info/top_level.txt'
adding 'khal-0.11.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built khal-0.11.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for khal-0.11.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed khal-0.11.3-py3-none-any.whl
make: Entering directory '/build/source/doc'
sphinx-build -b man -d build/doctrees   source build/man
Running Sphinx v8.1.3
loading translations [en]... done
making output directory... done
Converting `source_suffix = '.rst'` to `source_suffix = {'.rst': 'restructuredtext'}`.
ERROR: Invalid value `None` in intersphinx_mapping['http://docs.python.org/']. Expected a two-element tuple or list.

Configuration error:
Invalid `intersphinx_mapping` configuration (1 error).
make: *** [Makefile:131: man] Error 2
make: Leaving directory '/build/source/doc'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos-24.11"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`


### Notify maintainers

@gebner 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380562
