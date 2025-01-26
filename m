From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Sun, 26 Jan 2025 13:57:31 +0000
Message-ID: <375850.c2614435812@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2614435812
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like if I use 24.11 and do not mix stable and unstable packages I'm all good. I was running ollama from unstable with rocm packages from unstable as well. Thanks for the update I will just need to wait then. Cheers

Note that the present PR will not fix ollama-rocm, since rocblas still doesn't build (see https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2608437280).
