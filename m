From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.4.3 -> 1.5.0
Date: Fri, 03 Jan 2025 21:00:37 +0000
Message-ID: <370707.c2569812873@nixpkgs.nixlore.dev>
In-Reply-To: <370707@nixpkgs.nixlore.dev>
References: <370707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370707#issuecomment-2569812873
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs:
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
unpacking source archive /nix/store/06k9xfzc2vywkcjnqkfgpl8s5lyyqr2d-piston-cli-1.5.0.tar.gz
source root is piston-cli-1.5.0
setting SOURCE_DATE_EPOCH to timestamp 1633081617 of file piston-cli-1.5.0/PKG-INFO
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
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mpiston_cli-1.5.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/piston-cli-1.5.0/dist /build/piston-cli-1.5.0
Unpacking to: unpacked/piston_cli-1.5.0...OK
Repacking wheel as ./piston_cli-1.5.0-py3-none-any.whl...OK
/build/piston-cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for piston_cli-1.5.0-py3-none-any.whl
  - appdirs not installed
  - click not installed
  - coloredlogs not installed
  - requests-cache not installed
```
