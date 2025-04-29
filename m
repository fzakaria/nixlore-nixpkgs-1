From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Tue, 29 Apr 2025 07:02:12 +0000
Message-ID: <402608.rc2065656604@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2064962706@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2064962706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2065656604
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  python3Packages,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "Satochip-Utils";
> +  version = "0.3.0-beta";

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
unpacking source archive /nix/store/s0qjagr5p552r5q1i3pv3yds110smrb8-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/wordlist/english.txt"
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
[1m* Getting build dependencies for wheel...[0m

[2mTraceback (most recent call last):
  File "/nix/store/j78accvnvf1v7xl2m845y1n373amcmdl-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'[0m

[91mERROR[0m Backend 'setuptools.build_meta:__legacy__' is not available.
```
