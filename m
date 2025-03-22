From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxh: 0.8.12 -> 0.8.14
Date: Sat, 22 Mar 2025 09:49:19 +0000
Message-ID: <392025.c2745184773@nixpkgs.nixlore.dev>
In-Reply-To: <392025@nixpkgs.nixlore.dev>
References: <392025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392025#issuecomment-2745184773
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
; nix run '.#xxh'
error: builder for '/nix/store/4z05vjl0xd51jjr1qgwdddp3dgqbc0g2-xxh-0.8.14.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'xxh_xxh/__init__.py'
       > adding 'xxh_xxh/config.xxhc'
       > adding 'xxh_xxh/shell.py'
       > adding 'xxh_xxh/xxh.bash'
       > adding 'xxh_xxh/xxh.py'
       > adding 'xxh_xxh/xxh.xsh'
       > adding 'xxh_xxh/xxh.zsh'
       > adding 'xxh_xxh-0.8.14.data/scripts/xxh'
       > adding 'xxh_xxh-0.8.14.data/scripts/xxh.bash'
       > adding 'xxh_xxh-0.8.14.data/scripts/xxh.xsh'
       > adding 'xxh_xxh-0.8.14.data/scripts/xxh.zsh'
       > adding 'xxh_xxh-0.8.14.dist-info/LICENSE'
       > adding 'xxh_xxh-0.8.14.dist-info/METADATA'
       > adding 'xxh_xxh-0.8.14.dist-info/WHEEL'
       > adding 'xxh_xxh-0.8.14.dist-info/top_level.txt'
       > adding 'xxh_xxh-0.8.14.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built xxh_xxh-0.8.14-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for xxh_xxh-0.8.14-py3-none-any.whl
       >   - pexpect not installed
       >   - pyyaml not installed
       For full logs, run:
         nix-store -l /nix/store/4z05vjl0xd51jjr1qgwdddp3dgqbc0g2-xxh-0.8.14.drv
; nix-store -l /nix/store/4z05vjl0xd51jjr1qgwdddp3dgqbc0g2-xxh-0.8.14.drv|cat -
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
unpacking source archive /nix/store/sv72q1q2p003by7y457vynkcpv4pwpin-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/xxh/xxh_xxh/xxh.zsh"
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
running egg_info
creating xxh_xxh.egg-info
writing xxh_xxh.egg-info/PKG-INFO
writing dependency_links to xxh_xxh.egg-info/dependency_links.txt
writing requirements to xxh_xxh.egg-info/requires.txt
writing top-level names to xxh_xxh.egg-info/top_level.txt
writing manifest file 'xxh_xxh.egg-info/SOURCES.txt'
reading manifest file 'xxh_xxh.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'xxh_xxh.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/xxh_xxh
copying xxh/xxh_xxh/__init__.py -> build/lib/xxh_xxh
copying xxh/xxh_xxh/xxh.py -> build/lib/xxh_xxh
copying xxh/xxh_xxh/shell.py -> build/lib/xxh_xxh
running egg_info
writing xxh_xxh.egg-info/PKG-INFO
writing dependency_links to xxh_xxh.egg-info/dependency_links.txt
writing requirements to xxh_xxh.egg-info/requires.txt
writing top-level names to xxh_xxh.egg-info/top_level.txt
reading manifest file 'xxh_xxh.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'xxh_xxh.egg-info/SOURCES.txt'
copying xxh/xxh_xxh/config.xxhc -> build/lib/xxh_xxh
copying xxh/xxh_xxh/xxh.bash -> build/lib/xxh_xxh
copying xxh/xxh_xxh/xxh.xsh -> build/lib/xxh_xxh
copying xxh/xxh_xxh/xxh.zsh -> build/lib/xxh_xxh
running build_scripts
creating build/scripts-3.12
copying and adjusting xxh/xxh -> build/scripts-3.12
copying xxh/xxh_xxh/xxh.zsh -> build/scripts-3.12
copying xxh/xxh_xxh/xxh.xsh -> build/scripts-3.12
copying xxh/xxh_xxh/xxh.bash -> build/scripts-3.12
changing mode of build/scripts-3.12/xxh from 644 to 755
changing mode of build/scripts-3.12/xxh.zsh from 644 to 755
changing mode of build/scripts-3.12/xxh.xsh from 644 to 755
changing mode of build/scripts-3.12/xxh.bash from 644 to 755
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/xxh_xxh
copying build/lib/xxh_xxh/__init__.py -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/xxh.bash -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/xxh.zsh -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/config.xxhc -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/xxh.xsh -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/xxh.py -> build/bdist.linux-x86_64/wheel/./xxh_xxh
copying build/lib/xxh_xxh/shell.py -> build/bdist.linux-x86_64/wheel/./xxh_xxh
running install_egg_info
Copying xxh_xxh.egg-info to build/bdist.linux-x86_64/wheel/./xxh_xxh-0.8.14-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts
copying build/scripts-3.12/xxh.bash -> build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts
copying build/scripts-3.12/xxh.zsh -> build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts
copying build/scripts-3.12/xxh.xsh -> build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts
copying build/scripts-3.12/xxh -> build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts/xxh.bash to 755
changing mode of build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts/xxh.zsh to 755
changing mode of build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts/xxh.xsh to 755
changing mode of build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.data/scripts/xxh to 755
creating build/bdist.linux-x86_64/wheel/xxh_xxh-0.8.14.dist-info/WHEEL
creating '/build/source/dist/.tmp-7g3pnnes/xxh_xxh-0.8.14-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'xxh_xxh/__init__.py'
adding 'xxh_xxh/config.xxhc'
adding 'xxh_xxh/shell.py'
adding 'xxh_xxh/xxh.bash'
adding 'xxh_xxh/xxh.py'
adding 'xxh_xxh/xxh.xsh'
adding 'xxh_xxh/xxh.zsh'
adding 'xxh_xxh-0.8.14.data/scripts/xxh'
adding 'xxh_xxh-0.8.14.data/scripts/xxh.bash'
adding 'xxh_xxh-0.8.14.data/scripts/xxh.xsh'
adding 'xxh_xxh-0.8.14.data/scripts/xxh.zsh'
adding 'xxh_xxh-0.8.14.dist-info/LICENSE'
adding 'xxh_xxh-0.8.14.dist-info/METADATA'
adding 'xxh_xxh-0.8.14.dist-info/WHEEL'
adding 'xxh_xxh-0.8.14.dist-info/top_level.txt'
adding 'xxh_xxh-0.8.14.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built xxh_xxh-0.8.14-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xxh_xxh-0.8.14-py3-none-any.whl
  - pexpect not installed
  - pyyaml not installed

```
