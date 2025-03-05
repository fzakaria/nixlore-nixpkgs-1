From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 05 Mar 2025 08:31:47 +0000
Message-ID: <387155.c2700213280@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2700213280
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gets to run the tests but then some llvm tests fail (aarch64-darwin):
```
********************
********************
Failed Tests (3):
  LLVM :: ExecutionEngine/OrcLazy/basic-object-file-loading.ll
  LLVM :: ExecutionEngine/OrcLazy/static-library-support.ll
  LLVM :: ExecutionEngine/OrcLazy/weak-non-materialization.ll

********************
Unexpectedly Passed Tests (2):
  LLVM :: tools/llvm-ar/extract.test
  LLVM :: tools/llvm-ar/print.test
```
