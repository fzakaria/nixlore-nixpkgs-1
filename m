From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.triton: 3.1.0 -> 3.3.1
Date: Sun, 29 Jun 2025 13:30:10 +0000
Message-ID: <419179.c3016697821@nixpkgs.nixlore.dev>
In-Reply-To: <419179@nixpkgs.nixlore.dev>
References: <419179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419179#issuecomment-3016697821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage (1) Bumping the hash of triton-llvm (second commit) and (2) rebasing the patch `004-nvidia-allow-static-ptxas-path.patch` gets it to build successfully. The rest of the changes are maintenance.

When running `nixpkgs-review`, I still get a failing `triton-llvm`:
```
applying patch /nix/store/9v5qnvfb6mgfjkmjwxhdk0l1sbayjk6p-84837e3cc1cf17ed71580e3ea38299ed2bfaa5f6.patch
patching file llvm/tools/llvm-exegesis/lib/BenchmarkRunner.cpp
Hunk #1 FAILED at 466.
1 out of 1 hunk FAILED -- saving rejects to file llvm/tools/llvm-exegesis/lib/BenchmarkRunner.cpp.rej
```
