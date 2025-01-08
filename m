From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Wed, 08 Jan 2025 17:17:42 +0000
Message-ID: <371840.c2578207675@nixpkgs.nixlore.dev>
In-Reply-To: <371840@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#issuecomment-2578207675
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you add the test deps this returns:
```
> Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-python3.12-tivars-0.9.2.drv-0/ in /nix/store/xcs0dqy0q45a11smb2iz09zdxif7fhvs-python3.12-tivars-0.9.2...
       > patching script interpreter paths in /nix/store/xcs0dqy0q45a11smb2iz09zdxif7fhvs-python3.12-tivars-0.9.2
       > stripping (with command strip and flags -S) in  /nix/store/xcs0dqy0q45a11smb2iz09zdxif7fhvs-python3.12-tivars-0.9.2/lib
       > checking for references to /private/tmp/nix-build-python3.12-tivars-0.9.2.drv-0/ in /nix/store/8rj9x9m5xldcnrcig69jq22lwy0w95p0-python3.12-tivars-0.9.2-dist...
       > patching script interpreter paths in /nix/store/8rj9x9m5xldcnrcig69jq22lwy0w95p0-python3.12-tivars-0.9.2-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: tivars
       > Running phase: unittestCheckPhase
       > Executing unittestCheckPhase
       >
       > ----------------------------------------------------------------------
       > Ran 0 tests in 0.000s
       >
       > NO TESTS RAN
```
