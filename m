From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Fri, 25 Jul 2025 21:19:51 +0000
Message-ID: <422479.c3120397147@nixpkgs.nixlore.dev>
In-Reply-To: <422479@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#issuecomment-3120397147
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to fix this error:

```shell
error: builder for '/nix/store/1h0bskbfn9759wrjlv678m0s8avyl3nh-python3.13-rkzofficial-miraie-1.1.5.drv' failed with exit code 1;
       last 25 log lines:
       > unpacking source archive /nix/store/wgmcdff48m1x47midn82x85fhh0bwf5h-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/info.md"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/qc7ch6fgdl8vsvyy9wnd55jk8wsfhah1-python3.13-rkzofficial-miraie-1.1.5
       > checking for references to /build/ in /nix/store/qc7ch6fgdl8vsvyy9wnd55jk8wsfhah1-python3.13-rkzofficial-miraie-1.1.5...
       > patching script interpreter paths in /nix/store/qc7ch6fgdl8vsvyy9wnd55jk8wsfhah1-python3.13-rkzofficial-miraie-1.1.5
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: manifestCheckPhase
       > Executing manifestCheckPhase
       > Checking manifests ./custom_components/miraie/manifest.json
       >   - asyncio>=3.4.3 not installed
       For full logs, run:
         nix log /nix/store/1h0bskbfn9759wrjlv678m0s8avyl3nh-python3.13-rkzofficial-miraie-1.1.5.drv
```
