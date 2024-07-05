From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 20:42:38 +0000
Message-ID: <324489.c2211392098@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211392098
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, does this need a stdenv.hostPlatform.useLLVM check or similar? https://github.com/NixOS/nixpkgs/blob/755b915a158c9d588f08e9b08da9f7f3422070cc/pkgs/development/compilers/rust/rustc.nix#L61

Part of me wonders how libstdc++ is even available to link against.
