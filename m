From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Fri, 18 Jul 2025 12:46:03 +0000
Message-ID: <417354.c3089375103@nixpkgs.nixlore.dev>
In-Reply-To: <417354@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#issuecomment-3089375103
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how is it possible to check if the build is still broken?

`nix build ".#pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind"` seems to not build while `nix build ".#pkgsCross.musl64.pkgsStatic.llvmPackages.libunwind"` builds, is that expected?
