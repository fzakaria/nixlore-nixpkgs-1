From: "codpengu" <codpengu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autocpu-freg
Date: Fri, 04 Jul 2025 06:19:05 +0000
Message-ID: <393080.c3034671061@nixpkgs.nixlore.dev>
In-Reply-To: <393080@nixpkgs.nixlore.dev>
References: <393080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393080#issuecomment-3034671061
X-GitHub-Login: codpengu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still borked sadly @Ciznia @Sigmanificient 

```
error: builder for '/nix/store/gcizzzjrmyific0f7qvk09lcrkfs0mq1-python3.13-requests-2.32.4.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing setuptools-build-hook
       > Using setuptoolsBuildPhase
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mmj63ir54539qgf7bs6dcl5jwkwx5k1y-requests-2.32.4.tar.gz
       > source root is requests-2.32.4
       > setting SOURCE_DATE_EPOCH to timestamp 1749487281 of file "requests-2.32.4/setup.cfg"
       > Running phase: patchPhase
       > applying patch /nix/store/6zrqxay25ninx90fsz40b83gmwkqpsc7-ca-load-regression.patch
       > patching file src/requests/adapters.py
       > patching file src/requests/adapters.py
       > patching file src/requests/adapters.py
       > applying patch /nix/store/bq45vzz64ivvcskh7d50w4fnganifz61-CVE-2024-47081.patch
       > patching file src/requests/utils.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/requests/utils.py.rej
       For full logs, run:
         nix log /nix/store/gcizzzjrmyific0f7qvk09lcrkfs0mq1-python3.13-requests-2.32.4.drv
error: 1 dependencies of derivation '/nix/store/39kfng4sliq3sq6zd2cl0amf1cs054qp-python3.13-auto-cpufreq-2.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zns00bgmnivsb65rlsia5ws88gq73rvg-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9lbzbbi8bnk69m75sbv4jghs8bjjkl2z-system-path.drv' failed to build
```

Nevermind 😄 seems to be fixed after upgrading nixpkgs on the unstable branch
