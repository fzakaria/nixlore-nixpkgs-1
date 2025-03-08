From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 2.15.0 -> 3.1.3
Date: Sat, 08 Mar 2025 12:16:48 +0000
Message-ID: <388190.c2708237938@nixpkgs.nixlore.dev>
In-Reply-To: <388190@nixpkgs.nixlore.dev>
References: <388190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388190#issuecomment-2708237938
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build currently fails with

```
monophony> source root is source/source
monophony> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/source/pyproject.toml"
monophony> Running phase: patchPhase
monophony> Running phase: updateAutotoolsGnuConfigScriptsPhase
monophony> Running phase: configurePhase
monophony> no configure script, doing nothing
monophony> Running phase: pythonRuntimeDepsCheckHook
monophony> Executing pythonRuntimeDepsCheck
monophony> Finished executing pythonRuntimeDepsCheck
monophony> Running phase: glibPreInstallPhase
monophony> Running phase: glibPreInstallPhase
monophony> Running phase: glibPreInstallPhase
monophony> Running phase: glibPreInstallPhase
monophony> Running phase: installPhase
monophony> Executing pypaInstallPhase
monophony> /nix/store/px6xx8kqrz2aji4c144f5njnb3xnh8ax-pypa-install-hook/nix-support/setup-hook: line 8: pushd: dist: No such file or directory
```

@quadradical
