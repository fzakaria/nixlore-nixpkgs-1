From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Sat, 19 Apr 2025 12:36:53 +0000
Message-ID: <375330.c2816691378@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2816691378
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That PR worked around it so `pkgsLLVM.pkgsLLVMLibc.stdenv` evals. I think I have an idea why `pkgsLLVMLibc.stdenv` itself is failing

Is `pkgsLLVMLibc` alone actually useful? Why does it not imply everything `pkgsLLVM` does already?
