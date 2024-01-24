From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop LLVM11
Date: Wed, 24 Jan 2024 20:31:28 +0000
Message-ID: <283591.c1908868281@nixpkgs.nixlore.dev>
In-Reply-To: <283591@nixpkgs.nixlore.dev>
References: <283591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283591#issuecomment-1908868281
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per @reckenrode
> Bootstrap tools should probably be the minimally supported version of LLVM to prevent accidentally depending on the bootstrap version of LLVM matching the version in the stdenv.

so that will need to be changed from llvmPackages_16.
