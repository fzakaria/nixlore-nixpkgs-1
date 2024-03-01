From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] perl: enableParallelBuilding when not crossCompiling
Date: Fri, 01 Mar 2024 14:36:21 +0000
Message-ID: <292588.c1973314114@nixpkgs.nixlore.dev>
In-Reply-To: <292588@nixpkgs.nixlore.dev>
References: <292588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292588#issuecomment-1973314114
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg eval fails with an apparently unrelated error:
- https://gist.github.com/GrahamcOfBorg/c072cfa785b40288e15658513e0745a9
```
error: evaluation aborted with the following error message: 'cannot find attribute `llvmPackages.mlir''
```
