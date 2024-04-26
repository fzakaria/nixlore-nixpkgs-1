From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 26 Apr 2024 08:43:09 +0000
Message-ID: <291705.c2078922496@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2078922496
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.jaxlib-bin` fails on `x86_64-darwin` but this is also the case on `master`, so not a regression.
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: jaxlib jaxlib.cpu_feature_guard jaxlib.xla_client
/nix/store/kb4gvydlvdc4mql1s6arx6mn2pkfi08y-python-imports-check-hook.sh/nix-support/setup-hook: line 10: 56011 Illegal instruction: 4  /nix/store/d0lpzyjad99g4rm84d4mj3mw1iq8hl03-python3-3.11.9/bin/python3.11 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```
