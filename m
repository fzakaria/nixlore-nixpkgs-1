From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Fri, 24 Jan 2025 19:06:56 +0000
Message-ID: <375850.c2613204573@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2613204573
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have marked this PR as ready for review, not because I actively want it reviewed or merged before looking into what's up with `rocblas`, but because if someone can confirm that it fixes their use case I think merging this for now might make sense.

I'd guess a large proportion of people hitting this issue probably care only about gaming, and I've verified Steam works with this patch applied. It seems like a harmless workaround until #370435 is ready.
