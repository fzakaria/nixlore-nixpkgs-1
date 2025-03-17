From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Mon, 17 Mar 2025 03:19:51 +0000
Message-ID: <387155.c2727948283@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2727948283
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://termbin.com/i1da

```
--
RUN: at line 1: /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/bin/llc -filetype=obj -o /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/test/ExecutionEngine/OrcLazy/Output/basic-object-file-loading.ll.tmp /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/test/ExecutionEngine/OrcLazy/Inputs/foo-return-i32-0.ll
+ /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/bin/llc -filetype=obj -o /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/test/ExecutionEngine/OrcLazy/Output/basic-object-file-loading.ll.tmp /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/test/ExecutionEngine/OrcLazy/Inputs/foo-return-i32-0.ll
RUN: at line 2: /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/bin/lli -jit-kind=orc-lazy -extra-object /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/test/ExecutionEngine/OrcLazy/Output/basic-object-file-loading.ll.tmp /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/test/ExecutionEngine/OrcLazy/basic-object-file-loading.ll
+ /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/bin/lli -jit-kind=orc-lazy -extra-object /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/build/test/ExecutionEngine/OrcLazy/Output/basic-object-file-loading.ll.tmp /private/tmp/nix-build-llvm-20.1.0.drv-0/llvm-src-20.1.0/llvm/test/ExecutionEngine/OrcLazy/basic-object-file-loading.ll
JIT session error: Symbols not found: [ _foo ]
JIT session error: Failed to materialize symbols: { (main.impl, { _main }) }

--
```
