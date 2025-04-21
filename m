From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 12:20:07 +0000
Message-ID: <394444.c2818304976@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2818304976
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks finished. The second "neutral" check also [failed in llvm](https://logs.ofborg.org/?key=nixos/nixpkgs.394444&attempt_id=2abca931-5eeb-4932-8f82-92977c96a08a), any suggestions about the next steps? Can this MR be merged now? 
```
[4460/4460] Linking CXX executable unittests/tools/llvm-mca/LLVMMCATests
buildPhase completed in 56 minutes 56 seconds
Running phase: checkPhase
check flags: -j2 check-all
[1/2] Preparing lit tests
[1/2] Running all regression tests
llvm-lit: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/utils/lit/lit/llvm/config.py:508: note: using split-file: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/bin/split-file
llvm-lit: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/utils/lit/lit/llvm/config.py:508: note: using yaml2obj: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/bin/yaml2obj
llvm-lit: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/utils/lit/lit/llvm/config.py:508: note: using llvm-objcopy: /private/tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/bin/llvm-objcopy
An error occurred retrieving the git revision: [Errno 2] No such file or directory: 'git'
-- Testing: 54377 tests, 2 workers --
error: building of '/nix/store/35mns62bgcxm5rbrrmgab2xz5v88rc3d-llvm-19.1.7.drv^out' from .drv file timed out after 3600 seconds
```
