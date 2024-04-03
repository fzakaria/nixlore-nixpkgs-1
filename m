From: "nktrjsk" <nktrjsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] customtkinter: init at 5.2.2
Date: Wed, 03 Apr 2024 17:02:45 +0000
Message-ID: <301295.c2035126518@nixpkgs.nixlore.dev>
In-Reply-To: <301295@nixpkgs.nixlore.dev>
References: <301295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301295#issuecomment-2035126518
X-GitHub-Login: nktrjsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output from `nix-build`:

```
this derivation will be built:
  /nix/store/sipxjdk2flkjrx55aakj6q5km3l9hvx0-python3.11-customtkinter-5.2.2.drv
building '/nix/store/sipxjdk2flkjrx55aakj6q5km3l9hvx0-python3.11-customtkinter-5.2.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
unpacking source archive /nix/store/z0n05wa3mlg4qap90p2f42myyxln38h9-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/unit_tests/test_ctk_toplevel.py
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing pypaInstallPhase
/nix/store/k8if90zvnbyvkvsjssc00hglzqksghq0-pypa-install-hook/nix-support/setup-hook: line 8: pushd: dist: No such file or directory
error: builder for '/nix/store/sipxjdk2flkjrx55aakj6q5km3l9hvx0-python3.11-customtkinter-5.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/unit_tests/test_ctk_toplevel.py
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > /nix/store/k8if90zvnbyvkvsjssc00hglzqksghq0-pypa-install-hook/nix-support/setup-hook: line 8: pushd: dist: No such file or directory
```
