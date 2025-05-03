From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: init at 1.0.1
Date: Sat, 03 May 2025 21:59:50 +0000
Message-ID: <402192.c2848827745@nixpkgs.nixlore.dev>
In-Reply-To: <402192@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192#issuecomment-2848827745
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the build fails:
```
poliedros> Running phase: buildPhase
poliedros> build flags: -j4
poliedros> ninja: error: loading 'build.ninja': No such file or directory
error: builder for '/nix/store/9qdjknzc6b0snicw9bs2yb8i7w31dhnz-poliedros-1.0.1.drv' failed with exit code 1;
       last 17 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6pbbsw20brhzs8knw1hq3m2smkbhk76k-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/src/util.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j4
       > ninja: error: loading 'build.ninja': No such file or directory
```
