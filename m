From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Thu, 01 May 2025 16:36:03 +0000
Message-ID: <379434.c2845207702@nixpkgs.nixlore.dev>
In-Reply-To: <379434@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#issuecomment-2845207702
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: devpi_ldap
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ \(test_plugin_call\)
       > ImportError while loading conftest '/private/tmp/nix-build-python3.13-devpi-ldap-2.1.1.drv-0/source/tests/conftest.py'.
       > tests/conftest.py:1: in <module>
       >     from test_devpi_server.conftest import gentmp, httpget, makemapp  # noqa
       > E   ModuleNotFoundError: No module named 'test_devpi_server'
```
