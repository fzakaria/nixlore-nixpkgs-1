From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblas: fix building on aarch64-darwin
Date: Wed, 15 May 2024 09:03:56 +0000
Message-ID: <311786.c2111959737@nixpkgs.nixlore.dev>
In-Reply-To: <311786@nixpkgs.nixlore.dev>
References: <311786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311786#issuecomment-2111959737
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311786` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.theano
- python311Packages.theano.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.theanoWithoutCuda
- python311Packages.theanoWithoutCuda.dist

  2 packages failed to build:

- python311Packages.libgpuarray
- python311Packages.libgpuarray.dist

  1 package built:

- clblas
