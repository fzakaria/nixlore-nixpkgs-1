From: "zalphoid" <zalphoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: home-assistant component amcrest
Date: Tue, 28 May 2024 22:47:15 +0000
Message-ID: <315454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315454
X-GitHub-Login: zalphoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nixos-rebuild switch

### Build log
```
[root@zalphoid:/etc/nixos]# nixos-rebuild switch
building Nix...
building the system configuration...
these 5 derivations will be built:
  /nix/store/yfgzilg07dkkzk5jca78v8773gpzl8rd-python3.12-amcrest-1.9.8.drv
  /nix/store/nfr2bpd2q74h05sdvzx9drplm7si1w20-unit-home-assistant.service.drv
  /nix/store/3xzn368crb08b577gp6wy1rnnxirfprv-system-units.drv
  /nix/store/b7kbvhj63r89hkllnn6bqgv3xl4710gx-etc.drv
  /nix/store/p3x1zbgya14k92pynlnvxjvv4f5x7ijz-nixos-system-jsh-mm-24.05pre610435.1042fd8b148a.drv
building '/nix/store/yfgzilg07dkkzk5jca78v8773gpzl8rd-python3.12-amcrest-1.9.8.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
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
unpacking source archive /nix/store/vdcrzg86msdah3fzapigii7gq3jiadhy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tui/amcrest-tui
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
/nix/store/2bs5wmcfingkcwcm2ckd6n36hbacxjz0-python3.12-setuptools-69.1.1/lib/python3.12/site-packages/setuptools/dist.py:472: SetuptoolsDeprecationWarning: Invalid dash-separated options
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.

        By 2024-Sep-26, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
        ********************************************************************************

!!
  opt = self.warn_dash_deprecation(opt, section)
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/amcrest
copying src/amcrest/privacy_mode.py -> build/lib/amcrest
copying src/amcrest/config.py -> build/lib/amcrest
copying src/amcrest/motion_detection.py -> build/lib/amcrest
copying src/amcrest/network.py -> build/lib/amcrest
copying src/amcrest/special.py -> build/lib/amcrest
copying src/amcrest/exceptions.py -> build/lib/amcrest
copying src/amcrest/audio.py -> build/lib/amcrest
copying src/amcrest/snapshot.py -> build/lib/amcrest
copying src/amcrest/log.py -> build/lib/amcrest
copying src/amcrest/__init__.py -> build/lib/amcrest
copying src/amcrest/video.py -> build/lib/amcrest
copying src/amcrest/user_management.py -> build/lib/amcrest
copying src/amcrest/nas.py -> build/lib/amcrest
copying src/amcrest/event.py -> build/lib/amcrest
copying src/amcrest/record.py -> build/lib/amcrest
copying src/amcrest/system.py -> build/lib/amcrest
copying src/amcrest/storage.py -> build/lib/amcrest
copying src/amcrest/utils.py -> build/lib/amcrest
copying src/amcrest/media.py -> build/lib/amcrest
copying src/amcrest/ptz.py -> build/lib/amcrest
copying src/amcrest/http.py -> build/lib/amcrest
running egg_info
creating src/amcrest.egg-info
writing src/amcrest.egg-info/PKG-INFO
writing dependency_links to src/amcrest.egg-info/dependency_links.txt
writing requirements to src/amcrest.egg-info/requires.txt
writing top-level names to src/amcrest.egg-info/top_level.txt
writing manifest file 'src/amcrest.egg-info/SOURCES.txt'
reading manifest file 'src/amcrest.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'README.md'
adding license file 'COPYING'
adding license file 'AUTHORS'
writing manifest file 'src/amcrest.egg-info/SOURCES.txt'
copying src/amcrest/Makefile.am -> build/lib/amcrest
copying src/amcrest/py.typed -> build/lib/amcrest
running build_scripts
creating build/scripts-3.12
copying and adjusting cli/amcrest-cli -> build/scripts-3.12
copying and adjusting tui/amcrest-tui -> build/scripts-3.12
changing mode of build/scripts-3.12/amcrest-cli from 644 to 755
changing mode of build/scripts-3.12/amcrest-tui from 644 to 755
/nix/store/2bs5wmcfingkcwcm2ckd6n36hbacxjz0-python3.12-setuptools-69.1.1/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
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
creating build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/http.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/audio.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/user_management.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/storage.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/video.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/log.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/exceptions.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/record.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/system.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/network.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/privacy_mode.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/special.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/nas.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/py.typed -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/event.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/motion_detection.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/__init__.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/Makefile.am -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/media.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/config.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/ptz.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/utils.py -> build/bdist.linux-x86_64/wheel/amcrest
copying build/lib/amcrest/snapshot.py -> build/bdist.linux-x86_64/wheel/amcrest
running install_egg_info
Copying src/amcrest.egg-info to build/bdist.linux-x86_64/wheel/amcrest-1.9.8-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data
creating build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data/scripts
copying build/scripts-3.12/amcrest-cli -> build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data/scripts
copying build/scripts-3.12/amcrest-tui -> build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data/scripts/amcrest-cli to 755
changing mode of build/bdist.linux-x86_64/wheel/amcrest-1.9.8.data/scripts/amcrest-tui to 755
creating build/bdist.linux-x86_64/wheel/amcrest-1.9.8.dist-info/WHEEL
creating 'dist/amcrest-1.9.8-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'amcrest/Makefile.am'
adding 'amcrest/__init__.py'
adding 'amcrest/audio.py'
adding 'amcrest/config.py'
adding 'amcrest/event.py'
adding 'amcrest/exceptions.py'
adding 'amcrest/http.py'
adding 'amcrest/log.py'
adding 'amcrest/media.py'
adding 'amcrest/motion_detection.py'
adding 'amcrest/nas.py'
adding 'amcrest/network.py'
adding 'amcrest/privacy_mode.py'
adding 'amcrest/ptz.py'
adding 'amcrest/py.typed'
adding 'amcrest/record.py'
adding 'amcrest/snapshot.py'
adding 'amcrest/special.py'
adding 'amcrest/storage.py'
adding 'amcrest/system.py'
adding 'amcrest/user_management.py'
adding 'amcrest/utils.py'
adding 'amcrest/video.py'
adding 'amcrest-1.9.8.data/scripts/amcrest-cli'
adding 'amcrest-1.9.8.data/scripts/amcrest-tui'
adding 'amcrest-1.9.8.dist-info/AUTHORS'
adding 'amcrest-1.9.8.dist-info/COPYING'
adding 'amcrest-1.9.8.dist-info/METADATA'
adding 'amcrest-1.9.8.dist-info/WHEEL'
adding 'amcrest-1.9.8.dist-info/top_level.txt'
adding 'amcrest-1.9.8.dist-info/zip-safe'
adding 'amcrest-1.9.8.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed amcrest-1.9.8-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8
checking for references to /build/ in /nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8...
patching script interpreter paths in /nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8
stripping (with command strip and flags -S -p) in  /nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/lib /nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nfc2sqpq7ppc90x2f09xsxwvcjg7q383-python3.12-amcrest-1.9.8-dist
checking for references to /build/ in /nix/store/nfc2sqpq7ppc90x2f09xsxwvcjg7q383-python3.12-amcrest-1.9.8-dist...
patching script interpreter paths in /nix/store/nfc2sqpq7ppc90x2f09xsxwvcjg7q383-python3.12-amcrest-1.9.8-dist
Rewriting #!/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/bin/python3.12 to #!/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2
wrapping `/nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/bin/amcrest-tui'...
Rewriting #!/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/bin/python3.12 to #!/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2
wrapping `/nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/bin/amcrest-cli'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: amcrest
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/lib/python3.12/site-packages/amcrest/__init__.py", line 11, in <module>
    from .audio import Audio
  File "/nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/lib/python3.12/site-packages/amcrest/audio.py", line 16, in <module>
    from . import utils
  File "/nix/store/b6ybrixm0v9m2mqjmvwhh1scqdgc4m54-python3.12-amcrest-1.9.8/lib/python3.12/site-packages/amcrest/utils.py", line 17, in <module>
    from distutils import util
ModuleNotFoundError: No module named 'distutils'
error: builder for '/nix/store/yfgzilg07dkkzk5jca78v8773gpzl8rd-python3.12-amcrest-1.9.8.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/nfr2bpd2q74h05sdvzx9drplm7si1w20-unit-home-assistant.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3xzn368crb08b577gp6wy1rnnxirfprv-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b7kbvhj63r89hkllnn6bqgv3xl4710gx-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p3x1zbgya14k92pynlnvxjvv4f5x7ijz-nixos-system-jsh-mm-24.05pre610435.1042fd8b148a.drv' failed to build
```
### Additional context

Here is my config for home-assistant:
```nix
home-assistant = {
      enable = true;
      extraComponents = [
        "sense"
        "homekit"
        "generic"
        "amcrest"
      ];
      config = {
        default_config = {};
      };
};
```
### Notify maintainers

@fabaff @mweinelt @Mic92

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@zalphoid:/etc/nixos]# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05pre610435.1042fd8b148a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315454
