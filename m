From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8102Binary: don't pass llvmPackages_9
Date: Thu, 25 Jan 2024 04:56:18 +0000
Message-ID: <283656.c1909354958@nixpkgs.nixlore.dev>
In-Reply-To: <283656@nixpkgs.nixlore.dev>
References: <283656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283656#issuecomment-1909354958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, aarch64-linux is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.283656&attempt_id=96906d9f-8182-42a5-b8f1-55c6697131c4) the assertion so this doesn't seem like as simple of a removal as LLVM6.
