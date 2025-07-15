From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.15 -> 0.6.16
Date: Tue, 15 Jul 2025 11:47:41 +0000
Message-ID: <425382.r3019955660@nixpkgs.nixlore.dev>
In-Reply-To: <425382@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382#pullrequestreview-3019955660
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425382/merge#open-webui --print-out-paths --impure
error: builder for '/nix/store/gmpl4s1drn2qy2awr911m4s72k6vrsl2-python3.13-pgvector-0.4.1.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1
       > checking for references to /build/ in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1...
       > patching script interpreter paths in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1
       > stripping (with command strip and flags -S -p) in  /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist
       > checking for references to /build/ in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist...
       > patching script interpreter paths in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pgvector
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > /nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
       > initdb not found. Did you add postgresql to the nativeCheckInputs?
       For full logs, run:
         nix log /nix/store/gmpl4s1drn2qy2awr911m4s72k6vrsl2-python3.13-pgvector-0.4.1.drv
warning: killing stray builder process 628025 ()...
error: 1 dependencies of derivation '/nix/store/n7kadcz6y6gbzixxd5987a6lr18k81xj-open-webui-0.6.16.drv' failed to build
```
