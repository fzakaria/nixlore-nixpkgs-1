From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.dm-haiku: 0.10.0 -> 0.11.0
Date: Tue, 09 Jan 2024 20:58:02 +0000
Message-ID: <279901.c1883781472@nixpkgs.nixlore.dev>
In-Reply-To: <279901@nixpkgs.nixlore.dev>
References: <279901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279901#issuecomment-1883781472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests (`python311Packages.dm-haiku.tests`) are failing, but that was already the case before this update (exact same error):
```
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
unpacking source archive /nix/store/n6gxl12zl30r0y7qs0ly76pzv3fa4mwy-python3.11-dm-haiku-0.0.11-testsout
source root is python3.11-dm-haiku-0.0.11-testsout
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file python3.11-dm-haiku-0.0.11-testsout/examples/vqvae_example.ipynb
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
The build contains no ./dist directory.
If this project is not setuptools-based, pass

  format = "other";

to buildPythonApplication/buildPythonPackage or another appropriate value as described here:

  https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
```
