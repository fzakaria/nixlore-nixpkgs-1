From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 16:01:15 +0000
Message-ID: <328247.c2241192372@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2241192372
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ... /nix/store/hhxigrm3kdbn1rdia705ns76y7al7pi7-triton-llvm-llvmorg-19-init/bin/llvm-lit ... does not exist
> 
> I believe this was previosuly consumed from `getExe lit`, which was exposed via `nativeBuildInputs` and `PATH`

no the getExe lit, was my attempt on fixing the llvm-lit stuff. since the triton-lllvm dosn't outputs llvm-lit. there is an extra pkg "lit" which has llvm-lit in it. but sadly it didnt modifies the path choosen.
