From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Wed, 22 Jan 2025 22:58:08 +0000
Message-ID: <375850.c2608437280@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2608437280
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log output of the `rocblas` build is full of output produced by this line (probably not from that exact commit though):
https://github.com/ROCm/hipBLASLt/blob/a11ccf64efcd818106dbe37768f69dfcc0a7ff22/tensilelite/Tensile/SolutionStructs.py#L1297
