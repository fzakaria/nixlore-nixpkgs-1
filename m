From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 26 Apr 2024 09:20:04 +0000
Message-ID: <291705.c2078987058@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2078987058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 291705` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.jax
- python312Packages.jax.dist

  9 packages built:

- cudaPackages_11.backendStdenv
- cudaPackages_11.markForCudatoolkitRootHook
- cudaPackages_11.setupCudaHook
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib-bin
- python311Packages.jaxlib-bin.dist
- python312Packages.jaxlib-bin
- python312Packages.jaxlib-bin.dist
