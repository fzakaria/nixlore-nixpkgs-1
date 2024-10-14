From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Mon, 14 Oct 2024 15:21:50 +0000
Message-ID: <348417.c2411582874@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2411582874
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
>
>     * lenovo-legion
>
>     * lenovo-legion.dist

But it built just well on my machine. Build log:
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
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gxprayzqiqikai10iw9zhlggja4pb5da-source
source root is source/python/legion_linux
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/python/legion_linux/setup.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/legion_linux
copying legion_linux/__init__.py -> build/lib/legion_linux
copying legion_linux/legion.py -> build/lib/legion_linux
copying legion_linux/legion_cli.py -> build/lib/legion_linux
copying legion_linux/legion_gui.py -> build/lib/legion_linux
copying legion_linux/legion_logo.png -> build/lib/legion_linux
copying legion_linux/legion_logo_light.png -> build/lib/legion_linux
copying legion_linux/legion_logo_dark.png -> build/lib/legion_linux
/nix/store/hsidk8mv1c7pl3bn6b1g20a3nws36v7q-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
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
creating build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/__init__.py -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion.py -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion_cli.py -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion_gui.py -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion_logo.png -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion_logo_light.png -> build/bdist.linux-x86_64/wheel/legion_linux
copying build/lib/legion_linux/legion_logo_dark.png -> build/bdist.linux-x86_64/wheel/legion_linux
running install_data
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/pixmaps
copying legion_linux/legion_logo.png -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/pixmaps/
copying legion_linux/legion_logo_light.png -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/pixmaps/
copying legion_linux/legion_logo_dark.png -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/pixmaps/
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/applications
copying legion_linux/legion_gui.desktop -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/applications/
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/polkit-1
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/polkit-1/actions
copying legion_linux/legion_cli.policy -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/polkit-1/actions/
copying legion_linux/legion_gui.policy -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/polkit-1/actions/
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux
copying legion_linux/extra/service/legiond.ini -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/balanced-ac.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/balanced-battery.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/balanced-performance-ac.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/balanced-performance-battery.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/performance-ac.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/performance-battery.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/quiet-ac.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
copying legion_linux/extra/service/profiles/quiet-battery.yaml -> build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.data/data/share/legion_linux/
running install_egg_info
running egg_info
creating legion_linux.egg-info
writing legion_linux.egg-info/PKG-INFO
writing dependency_links to legion_linux.egg-info/dependency_links.txt
writing entry points to legion_linux.egg-info/entry_points.txt
writing requirements to legion_linux.egg-info/requires.txt
writing top-level names to legion_linux.egg-info/top_level.txt
writing manifest file 'legion_linux.egg-info/SOURCES.txt'
reading manifest file 'legion_linux.egg-info/SOURCES.txt'
writing manifest file 'legion_linux.egg-info/SOURCES.txt'
Copying legion_linux.egg-info to build/bdist.linux-x86_64/wheel/legion_linux-0.0.18-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/legion_linux-0.0.18.dist-info/WHEEL
creating 'dist/legion_linux-0.0.18-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'legion_linux/__init__.py'
adding 'legion_linux/legion.py'
adding 'legion_linux/legion_cli.py'
adding 'legion_linux/legion_gui.py'
adding 'legion_linux/legion_logo.png'
adding 'legion_linux/legion_logo_dark.png'
adding 'legion_linux/legion_logo_light.png'
adding 'legion_linux-0.0.18.data/data/share/applications/legion_gui.desktop'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/balanced-ac.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/balanced-battery.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/balanced-performance-ac.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/balanced-performance-battery.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/legiond.ini'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/performance-ac.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/performance-battery.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/quiet-ac.yaml'
adding 'legion_linux-0.0.18.data/data/share/legion_linux/quiet-battery.yaml'
adding 'legion_linux-0.0.18.data/data/share/pixmaps/legion_logo.png'
adding 'legion_linux-0.0.18.data/data/share/pixmaps/legion_logo_dark.png'
adding 'legion_linux-0.0.18.data/data/share/pixmaps/legion_logo_light.png'
adding 'legion_linux-0.0.18.data/data/share/polkit-1/actions/legion_cli.policy'
adding 'legion_linux-0.0.18.data/data/share/polkit-1/actions/legion_gui.policy'
adding 'legion_linux-0.0.18.dist-info/METADATA'
adding 'legion_linux-0.0.18.dist-info/WHEEL'
adding 'legion_linux-0.0.18.dist-info/entry_points.txt'
adding 'legion_linux-0.0.18.dist-info/top_level.txt'
adding 'legion_linux-0.0.18.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed legion_linux-0.0.18-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: qtOwnPathsHook
@nix { "action": "setPhase", "phase": "qtOwnPathsHook" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18
checking for references to /build/ in /nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18...
patching script interpreter paths in /nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18
stripping (with command strip and flags -S -p) in  /nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18/lib /nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/197vgsbp7q7w76w2sq8c8pq8ahaqwj1q-lenovo-legion-app-0.0.18-dist
checking for references to /build/ in /nix/store/197vgsbp7q7w76w2sq8c8pq8ahaqwj1q-lenovo-legion-app-0.0.18-dist...
patching script interpreter paths in /nix/store/197vgsbp7q7w76w2sq8c8pq8ahaqwj1q-lenovo-legion-app-0.0.18-dist
Rewriting #!/nix/store/l6z671x7a5sf5r5z6rfp9fn0vpl9k5d4-python3-3.12.5/bin/python3.12 to #!/nix/store/l6z671x7a5sf5r5z6rfp9fn0vpl9k5d4-python3-3.12.5
wrapping `/nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18/bin/legion_cli'...
Rewriting #!/nix/store/l6z671x7a5sf5r5z6rfp9fn0vpl9k5d4-python3-3.12.5/bin/python3.12 to #!/nix/store/l6z671x7a5sf5r5z6rfp9fn0vpl9k5d4-python3-3.12.5
wrapping `/nix/store/4680670kj841jvdj65z69f5krrizyhzr-lenovo-legion-app-0.0.18/bin/legion_gui'...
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
Running phase: postPatchMkspecs
@nix { "action": "setPhase", "phase": "postPatchMkspecs" }
```
