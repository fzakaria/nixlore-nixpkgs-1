From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Wed, 10 Apr 2024 21:01:39 +0000
Message-ID: <291705.r1992662501@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#pullrequestreview-1992662501
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together @GaetanLepage ! The two questions before merging:
1. Why get rid of `cudaPackagesGoogle`? Is this necessary?
2. Can you confirm that the [new CUDA-specific tests](https://github.com/NixOS/nixpkgs/blob/ddcd5f27629170e0f2d408a52ed6e90727f74de1/pkgs/development/python-modules/jax/default.nix#L130-L145) are passing?
