From: "me00001" <me00001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-zbar
Date: Fri, 22 Mar 2024 22:59:44 +0000
Message-ID: <298195.c2016057514@nixpkgs.nixlore.dev>
In-Reply-To: <298195@nixpkgs.nixlore.dev>
References: <298195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298195#issuecomment-2016057514
X-GitHub-Login: me00001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>For full logs, run 'nix-store -l /nix/store/myznrshmhbm1na9f83lwqszbmyibd3gh-python3.11-python-zbar-0.23.93.drv'.
```
$ nix-store -l /nix/store/myznrshmhbm1na9f83lwqszbmyibd3gh-python3.11-python-zbar-0.23.93.drv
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/apslpr81spwy1dmf7p7spmp77wh57m4q-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/zbarimg/zbarimg.rc
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/q29l26617j3h11y2cchll095qdnq2z87-0001-python-enum-fix-build-for-Python-3.11.patch
patching file python/enum.c
Hunk #1 FAILED at 52.
Hunk #2 FAILED at 143.
2 out of 2 hunks FAILED -- saving rejects to file python/enum.c.rej

```

https://github.com/NixOS/nixpkgs/blob/20f77aa09916374aa3141cbc605c955626762c9a/pkgs/development/python-modules/python-zbar/default.nix#L21-L26
