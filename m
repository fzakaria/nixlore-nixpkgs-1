From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sun, 28 Jan 2024 16:35:20 +0000
Message-ID: <283989.c1913653990@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1913653990
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @vgvassilev!
> 
> Could you tell me where to find the necessary version of Clang? In the past I've used the tagged commits from the repo at http://root.cern/git/clang.git. But this lacks a `cling-v1.0` tag -- the latest available is `cling-v0.9`.

We have switched to the llvm monorepo: https://github.com/root-project/llvm-project/ the tag that goes with v1.0 is cling-llvm13. @hahnjo, we might need to create an alias for this tag `cling-v1.0` which will have more meaningful relationship between the cling version and the llvm version...

> 
> Also, would it be possible to create a GitHub release for the new Cling 1.0 on https://github.com/root-project/cling ?

Done.
