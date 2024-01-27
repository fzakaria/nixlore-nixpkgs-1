From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:49:33 +0000
Message-ID: <283989.c1912953591@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912953591
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They did [tag the release](https://github.com/root-project/cling/releases/tag/v1.0), it was just oddly announced in vgvassilev's repo.

Also, the official instruction is always to [build in-tree with their own fork of LLVM](https://github.com/root-project/cling/tree/v1.0#building-from-source), and building with `llvmPackages_13` is likely broken and unsupported anyway (vgvassilev/cling#230).
