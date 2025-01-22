From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Wed, 22 Jan 2025 22:16:51 +0000
Message-ID: <375850.c2608383739@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2608383739
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have marked this PR as ready for review, not because I actively want it reviewed or merged before looking into what's up with `rocblas`, but because if someone can confirm that it fixes their use case I think merging this for now might make sense.
