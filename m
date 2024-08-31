From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.14.2 -> 2.15.0
Date: Sat, 31 Aug 2024 19:31:04 +0000
Message-ID: <338656.c2323024013@nixpkgs.nixlore.dev>
In-Reply-To: <338656@nixpkgs.nixlore.dev>
References: <338656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338656#issuecomment-2323024013
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> 
>     * rocmPackages_5.migraphx

Already broken in the base branch:

```
rocmlir-rock> /build/source/mlir/include/mlir/Conversion/TosaToRock/TosaToRock.h:21:10: fatal error: 'mlir/Conversion/RocMLIRPasses.h.inc' file not found                                                                                     
rocmlir-rock> #include "mlir/Conversion/RocMLIRPasses.h.inc"                                                                                                                                                                                  
rocmlir-rock>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                                                                                                  
rocmlir-rock> 1 error generated.
```
