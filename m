From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: unbreak for cudaPackages_12
Date: Thu, 25 Jan 2024 06:48:24 +0000
Message-ID: <283640.c1909452467@nixpkgs.nixlore.dev>
In-Reply-To: <283640@nixpkgs.nixlore.dev>
References: <283640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283640#issuecomment-1909452467
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well `nix-cuda-test` built for both CUDA 11 and 12; I'm running the small ViT model to see whether there's any sort of horrible regression caused by disabling Fortran.
