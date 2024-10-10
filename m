From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.furl
Date: Thu, 10 Oct 2024 07:37:05 +0000
Message-ID: <347682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347682
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p python310 python310Packages.furl`

### Build log
```
this derivation will be built:
  /nix/store/a5qr48kxfdxmcb4qd95ba4gf3fkjzmgx-python3.10-furl-2.1.3.drv
building '/nix/store/a5qr48kxfdxmcb4qd95ba4gf3fkjzmgx-python3.10-furl-2.1.3.drv'...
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
unpacking source archive /nix/store/75fsvg5mr6g6jfqwq57cz54pgvfbsixn-furl-2.1.3.tar.gz
source root is furl-2.1.3
setting SOURCE_DATE_EPOCH to timestamp 1632778273 of file furl-2.1.3/setup.cfg
Running phase: patchPhase
substituteStream() in derivation python3.10-furl-2.1.3: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tests/test_furl.py')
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
creating build/lib/furl
copying furl/omdict1D.py -> build/lib/furl
copying furl/common.py -> build/lib/furl
copying furl/__init__.py -> build/lib/furl
copying furl/furl.py -> build/lib/furl
copying furl/__version__.py -> build/lib/furl
copying furl/compat.py -> build/lib/furl
running egg_info
writing furl.egg-info/PKG-INFO
writing dependency_links to furl.egg-info/dependency_links.txt
writing requirements to furl.egg-info/requires.txt
writing top-level names to furl.egg-info/top_level.txt
reading manifest file 'furl.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.md'
writing manifest file 'furl.egg-info/SOURCES.txt'
/nix/store/yf2vmd4ga7ak7bl0mq0rllfzkkhywlz4-python3.10-setuptools-69.5.1/lib/python3.10/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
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
creating build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/omdict1D.py -> build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/common.py -> build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/__init__.py -> build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/furl.py -> build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/__version__.py -> build/bdist.linux-x86_64/wheel/furl
copying build/lib/furl/compat.py -> build/bdist.linux-x86_64/wheel/furl
running install_egg_info
Copying furl.egg-info to build/bdist.linux-x86_64/wheel/furl-2.1.3-py3.10.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/furl-2.1.3.dist-info/WHEEL
creating 'dist/furl-2.1.3-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'furl/__init__.py'
adding 'furl/__version__.py'
adding 'furl/common.py'
adding 'furl/compat.py'
adding 'furl/furl.py'
adding 'furl/omdict1D.py'
adding 'furl-2.1.3.dist-info/LICENSE.md'
adding 'furl-2.1.3.dist-info/METADATA'
adding 'furl-2.1.3.dist-info/WHEEL'
adding 'furl-2.1.3.dist-info/top_level.txt'
adding 'furl-2.1.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed furl-2.1.3-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/aawdnli7w2f5wly6nlh4pjq28mqqnzcm-python3.10-furl-2.1.3
checking for references to /build/ in /nix/store/aawdnli7w2f5wly6nlh4pjq28mqqnzcm-python3.10-furl-2.1.3...
patching script interpreter paths in /nix/store/aawdnli7w2f5wly6nlh4pjq28mqqnzcm-python3.10-furl-2.1.3
stripping (with command strip and flags -S -p) in  /nix/store/aawdnli7w2f5wly6nlh4pjq28mqqnzcm-python3.10-furl-2.1.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/24hgxjipv2k4m7nba9xy8jvczdlzzwrd-python3.10-furl-2.1.3-dist
checking for references to /build/ in /nix/store/24hgxjipv2k4m7nba9xy8jvczdlzzwrd-python3.10-furl-2.1.3-dist...
patching script interpreter paths in /nix/store/24hgxjipv2k4m7nba9xy8jvczdlzzwrd-python3.10-furl-2.1.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: furl
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.15, pytest-8.1.1, pluggy-1.4.0
rootdir: /build/furl-2.1.3
collected 78 items                                                             

tests/test_furl.py ..................................................... [ 67%]
.......F.............                                                    [ 94%]
tests/test_omdict1D.py ....                                              [100%]

=================================== FAILURES ===================================
____________________________ TestFurl.test_odd_urls ____________________________

self = <test_furl.TestFurl testMethod=test_odd_urls>

    def test_odd_urls(self):
        # Empty.
        f = furl.furl('')
        assert f.username is f.password is None
        assert f.scheme is f.host is f.port is f.netloc is None
        assert str(f.path) == ''
        assert str(f.query) == ''
        assert f.args == f.query.params == {}
        assert str(f.fragment) == ''
        assert f.url == ''
    
        url = (
            "sup://example.com/:@-._~!$&'()*+,=;:@-._~!$&'()*+,=:@-._~!$&'()*+"
            ",==?/?:@-._~!$'()*+,;=/?:@-._~!$'()*+,;==#/?:@-._~!$&'()*+,;=")
        pathstr = "/:@-._~!$&'()*+,=;:@-._~!$&'()*+,=:@-._~!$&'()*+,=="
        querystr = (
            quote_plus("/?:@-._~!$'()* ,;") + '=' +
            quote_plus("/?:@-._~!$'()* ,;=="))
        fragmentstr = quote_plus("/?:@-._~!$&'()* ,;=", '/?&=')
        f = furl.furl(url)
        assert f.scheme == 'sup'
        assert f.host == 'example.com'
        assert f.port is None
        assert f.netloc == 'example.com'
        assert str(f.path) == pathstr
        assert str(f.query) == querystr
        assert str(f.fragment) == fragmentstr
    
        # Scheme only.
        f = furl.furl('sup://')
        assert f.scheme == 'sup'
        assert f.host == f.netloc == ''
        assert f.port is None
        assert str(f.path) == str(f.query) == str(f.fragment) == ''
        assert f.args == f.query.params == {}
        assert f.url == 'sup://'
        f.scheme = None
        assert f.scheme is None and f.netloc == '' and f.url == '//'
        f.scheme = ''
        assert f.scheme == '' and f.netloc == '' and f.url == '://'
    
        f = furl.furl('sup:')
        assert f.scheme == 'sup'
        assert f.host is f.port is f.netloc is None
        assert str(f.path) == str(f.query) == str(f.fragment) == ''
        assert f.args == f.query.params == {}
        assert f.url == 'sup:'
        f.scheme = None
        assert f.url == '' and f.netloc is None
        f.scheme = ''
        assert f.url == ':' and f.netloc is None
    
        # Host only.
        f = furl.furl().set(host='pumps.meat')
        assert f.url == '//pumps.meat' and f.netloc == f.host == 'pumps.meat'
        f.host = None
        assert f.url == '' and f.host is f.netloc is None
        f.host = ''
        assert f.url == '//' and f.host == f.netloc == ''
    
        # Port only.
        f = furl.furl()
        f.port = 99
        assert f.url == '//:99' and f.netloc is not None
        f.port = None
        assert f.url == '' and f.netloc is None
    
        # urlparse.urlsplit() treats the first two '//' as the beginning
        # of a netloc, even if the netloc is empty.
        f = furl.furl('////path')
        assert f.netloc == '' and str(f.path) == '//path'
>       assert f.url == '////path'
E       AssertionError: assert '//////path' == '////path'
E         
E         - ////path
E         + //////path
E         ? ++

tests/test_furl.py:1642: AssertionError
=========================== short test summary info ============================
FAILED tests/test_furl.py::TestFurl::test_odd_urls - AssertionError: assert '//////path' == '////path'
========================= 1 failed, 77 passed in 7.23s =========================
error: builder for '/nix/store/a5qr48kxfdxmcb4qd95ba4gf3fkjzmgx-python3.10-furl-2.1.3.drv' failed with exit code 1;
       last 10 log lines:
       > E       AssertionError: assert '//////path' == '////path'
       > E         
       > E         - ////path
       > E         + //////path
       > E         ? ++
       >
       > tests/test_furl.py:1642: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_furl.py::TestFurl::test_odd_urls - AssertionError: assert '//////path' == '////path'
       > ========================= 1 failed, 77 passed in 7.23s =========================
       For full logs, run 'nix-store -l /nix/store/a5qr48kxfdxmcb4qd95ba4gf3fkjzmgx-python3.10-furl-2.1.3.drv'.
```
### Additional context

This breaks jupyterlab, i.e., `nix-shell -p python3 python310Packages.jupyterlab` runs into above error.

@vanzef

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.4169.797f7dc49e0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347682
