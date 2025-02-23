From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zluda: 3 -> 4-unstable-2025-01-28
Date: Sun, 23 Feb 2025 15:27:19 +0000
Message-ID: <383757.c2676923355@nixpkgs.nixlore.dev>
In-Reply-To: <383757@nixpkgs.nixlore.dev>
References: <383757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383757#issuecomment-2676923355
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need the mlir update for this to build?
> 
> ```
> In file included from /build/source/mlir/lib/Dialect/Rock/Transforms/ViewToTransform.cpp:14:
> /build/source/mlir/include/mlir/Conversion/TosaToRock/TosaToRock.h:21:10: fatal error: 'mlir/Conversion/RocMLIRPasses.h.inc' file not found
> #include "mlir/Conversion/RocMLIRPasses.h.inc"
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> ```

zluda3 is broken, so I updated it.
