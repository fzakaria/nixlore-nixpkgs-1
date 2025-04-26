From: "pyquest1" <pyquest1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qstylizer affects spyder: Does not install from repository
Date: Sat, 26 Apr 2025 01:06:22 +0000
Message-ID: <401923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401923
X-GitHub-Login: pyquest1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Don't know how to tell.  Running nix on Ubuntu.

### Describe the bug

Hi All,

Trying to install spyder and getting stuck on qstylizer which is a dependency.  I'm new to nix and am not sure how to fix broken packages/manually install them within the nix environment/ nix shell.

### Steps to reproduce

From the documentation the code should be used to install.

`nix-shell -p python312Packages.qstylizer`

### Expected behaviour

install qstylizer

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/lnvbfzwvcld4vg95rqyqk4hmz4w3p8cm-python3.12-qstylizer-0.2.2.drv
building '/nix/store/lnvbfzwvcld4vg95rqyqk4hmz4w3p8cm-python3.12-qstylizer-0.2.2.drv'...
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
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/s1sybgyxg4shww2s35vxsglvi6z6cyyl-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
/nix/store/hrah7k2vhfm2i6wxsy26kb9cdbwfjwdx-python3.12-setuptools-69.2.0/lib/python3.12/site-packages/setuptools/__init__.py:81: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
!!

        ********************************************************************************
        Requirements should be satisfied by a PEP 517 installer.
        If you are using pip, you can try `pip install --use-pep517`.
        ********************************************************************************

!!
  dist.fetch_build_eggs(dist.setup_requires)
/nix/store/hrah7k2vhfm2i6wxsy26kb9cdbwfjwdx-python3.12-setuptools-69.2.0/lib/python3.12/site-packages/setuptools/command/develop.py:40: EasyInstallDeprecationWarning: easy_install command is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` and ``easy_install``.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://github.com/pypa/setuptools/issues/917 for details.
        ********************************************************************************

!!
  easy_install.initialize_options(self)
/nix/store/hrah7k2vhfm2i6wxsy26kb9cdbwfjwdx-python3.12-setuptools-69.2.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/qstylizer
creating build/lib/qstylizer/descriptor
copying qstylizer/descriptor/subcontrol.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/pseudoprop.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/pseudostate.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/qclass.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/stylerule.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/prop.py -> build/lib/qstylizer/descriptor
copying qstylizer/descriptor/__init__.py -> build/lib/qstylizer/descriptor
copying qstylizer/style.py -> build/lib/qstylizer
copying qstylizer/parser.py -> build/lib/qstylizer
copying qstylizer/__init__.py -> build/lib/qstylizer
running egg_info
creating qstylizer.egg-info
writing qstylizer.egg-info/PKG-INFO
writing dependency_links to qstylizer.egg-info/dependency_links.txt
writing requirements to qstylizer.egg-info/requires.txt
writing top-level names to qstylizer.egg-info/top_level.txt
[pbr] Processing SOURCES.txt
writing manifest file 'qstylizer.egg-info/SOURCES.txt'
warning: no files found matching 'AUTHORS'
warning: no files found matching 'ChangeLog'
warning: no previously-included files found matching '.gitignore'
warning: no previously-included files found matching '.gitreview'
warning: no previously-included files matching '*.pyc' found anywhere in distribution
adding license file 'LICENSE.txt'
writing manifest file 'qstylizer.egg-info/SOURCES.txt'
/nix/store/hrah7k2vhfm2i6wxsy26kb9cdbwfjwdx-python3.12-setuptools-69.2.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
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
creating build/bdist.linux-x86_64/wheel/qstylizer
creating build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/subcontrol.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/pseudoprop.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/pseudostate.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/qclass.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/stylerule.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/prop.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/descriptor/__init__.py -> build/bdist.linux-x86_64/wheel/qstylizer/descriptor
copying build/lib/qstylizer/style.py -> build/bdist.linux-x86_64/wheel/qstylizer
copying build/lib/qstylizer/parser.py -> build/bdist.linux-x86_64/wheel/qstylizer
copying build/lib/qstylizer/__init__.py -> build/bdist.linux-x86_64/wheel/qstylizer
running install_egg_info
Copying qstylizer.egg-info to build/bdist.linux-x86_64/wheel/qstylizer-0.2.2-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/qstylizer-0.2.2.dist-info/WHEEL
creating 'dist/qstylizer-0.2.2-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'qstylizer/__init__.py'
adding 'qstylizer/parser.py'
adding 'qstylizer/style.py'
adding 'qstylizer/descriptor/__init__.py'
adding 'qstylizer/descriptor/prop.py'
adding 'qstylizer/descriptor/pseudoprop.py'
adding 'qstylizer/descriptor/pseudostate.py'
adding 'qstylizer/descriptor/qclass.py'
adding 'qstylizer/descriptor/stylerule.py'
adding 'qstylizer/descriptor/subcontrol.py'
adding 'qstylizer-0.2.2.dist-info/LICENSE.txt'
adding 'qstylizer-0.2.2.dist-info/METADATA'
adding 'qstylizer-0.2.2.dist-info/WHEEL'
adding 'qstylizer-0.2.2.dist-info/top_level.txt'
adding 'qstylizer-0.2.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed qstylizer-0.2.2-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/yhlymb3wm7xwxc37cvivgbmzskdmwhdw-python3.12-qstylizer-0.2.2
checking for references to /build/ in /nix/store/yhlymb3wm7xwxc37cvivgbmzskdmwhdw-python3.12-qstylizer-0.2.2...
patching script interpreter paths in /nix/store/yhlymb3wm7xwxc37cvivgbmzskdmwhdw-python3.12-qstylizer-0.2.2
stripping (with command strip and flags -S -p) in  /nix/store/yhlymb3wm7xwxc37cvivgbmzskdmwhdw-python3.12-qstylizer-0.2.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/9aq1nx8kq81w7nz51x3nmrnlizm4sh8y-python3.12-qstylizer-0.2.2-dist
checking for references to /build/ in /nix/store/9aq1nx8kq81w7nz51x3nmrnlizm4sh8y-python3.12-qstylizer-0.2.2-dist...
patching script interpreter paths in /nix/store/9aq1nx8kq81w7nz51x3nmrnlizm4sh8y-python3.12-qstylizer-0.2.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qstylizer
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.3, pytest-8.1.1, pluggy-1.4.0
rootdir: /build/source
configfile: pytest.ini
testpaths: test
plugins: mock-3.12.0
collected 70 items                                                             

test/integration/test_integration.py ..........................          [ 37%]
test/unit/test_style.py .........................F..................     [100%]

=================================== FAILURES ===================================
_________________________ test_create_child_rule_list __________________________

mocker = <pytest_mock.plugin.MockerFixture object at 0x7ffff5d84470>
style_class = <class 'qstylizer.style.StyleRule'>, css = <StyleSheet />

    def test_create_child_rule_list(mocker, style_class, css):
        import qstylizer.style
        style_list = "StyleListInstance"
        name = "test"
        mocker.patch.object(
            qstylizer.style, "StyleRuleList", return_value=style_list
        )
        mocked_set_child_rule = mocker.patch.object(style_class, "set_child_rule")
        assert css.create_child_rule_list(name) == style_list
>       mocked_set_child_rule.called_once_with(name, style_list)

test/unit/test_style.py:187: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <MagicMock name='set_child_rule' id='140737317670256'>
name = 'called_once_with'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
        elif self._mock_methods is not None:
            if name not in self._mock_methods or name in _all_magics:
                raise AttributeError("Mock object has no attribute %r" % name)
        elif _is_magic(name):
            raise AttributeError(name)
        if not self._mock_unsafe and (not self._mock_methods or name not in self._mock_methods):
            if name.startswith(('assert', 'assret', 'asert', 'aseert', 'assrt')) or name in _ATTRIB_DENY_LIST:
>               raise AttributeError(
                    f"{name!r} is not a valid assertion. Use a spec "
                    f"for the mock if {name!r} is meant to be an attribute.")
E               AttributeError: 'called_once_with' is not a valid assertion. Use a spec for the mock if 'called_once_with' is meant to be an attribute.. Did you mean: 'assert_called_once_with'?

/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/lib/python3.12/unittest/mock.py:663: AttributeError
=========================== short test summary info ============================
FAILED test/unit/test_style.py::test_create_child_rule_list - AttributeError: 'called_once_with' is not a valid assertion. Use a spec for...
========================= 1 failed, 69 passed in 0.26s =========================
/nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/lnvbfzwvcld4vg95rqyqk4hmz4w3p8cm-python3.12-qstylizer-0.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = <MagicMock name='set_child_rule' id='140737317670256'>
       > name = 'called_once_with'
       >
       >     def __getattr__(self, name):
       >         if name in {'_mock_methods', '_mock_unsafe'}:
       >             raise AttributeError(name)
       >         elif self._mock_methods is not None:
       >             if name not in self._mock_methods or name in _all_magics:
       >                 raise AttributeError("Mock object has no attribute %r" % name)
       >         elif _is_magic(name):
       >             raise AttributeError(name)
       >         if not self._mock_unsafe and (not self._mock_methods or name not in self._mock_methods):
       >             if name.startswith(('assert', 'assret', 'asert', 'aseert', 'assrt')) or name in _ATTRIB_DENY_LIST:
       > >               raise AttributeError(
       >                     f"{name!r} is not a valid assertion. Use a spec "
       >                     f"for the mock if {name!r} is meant to be an attribute.")
       > E               AttributeError: 'called_once_with' is not a valid assertion. Use a spec for the mock if 'called_once_with' is meant to be an attribute.. Did you mean: 'assert_called_once_with'?
       >
       > /nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/lib/python3.12/unittest/mock.py:663: AttributeError
       > =========================== short test summary info ============================
       > FAILED test/unit/test_style.py::test_create_child_rule_list - AttributeError: 'called_once_with' is not a valid assertion. Use a spec for...
       > ========================= 1 failed, 69 passed in 0.26s =========================
       > /nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/lnvbfzwvcld4vg95rqyqk4hmz4w3p8cm-python3.12-qstylizer-0.2.2.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-57-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@drewrisinger

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401923
