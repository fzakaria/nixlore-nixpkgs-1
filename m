From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cvxpy darwin segfault
Date: Wed, 22 Nov 2023 01:13:11 +0000
Message-ID: <269040.c1821936319@nixpkgs.nixlore.dev>
In-Reply-To: <269040@nixpkgs.nixlore.dev>
References: <269040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269040#issuecomment-1821936319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x64-darwin still [fails](https://github.com/NixOS/nixpkgs/pull/269040/checks?check_run_id=18911962359) with segfault in conic tests doesn't appear that Accelerate BLAS/LAPACK lib in python311Package.scs is the problem.  a stack trace would be nice...
