From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.openmp: fix cross build
Date: Wed, 29 Jan 2025 19:54:25 +0000
Message-ID: <375277.r2582086389@nixpkgs.nixlore.dev>
In-Reply-To: <375277@nixpkgs.nixlore.dev>
References: <375277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375277#pullrequestreview-2582086389
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building:
- [X] pkgs.llvmPackages.openmp
- [X] pkgsCross.riscv64.llvmPackages.openmp

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
