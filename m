From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Sun, 06 Oct 2024 20:21:29 +0000
Message-ID: <336465.c2395572770@nixpkgs.nixlore.dev>
In-Reply-To: <336465@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#issuecomment-2395572770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we update the `libclc` alias back to `llvmPackages_latest.libclc` or permanently point it to `llvmPackages.libclc`?

Having libclc be from llvmPackages_latest would be inconsistent with attributes for other LLVM components, like clang and LLVM, so I don't think we should do that.  The libclc attribute should probably be moved into all-packages.nix, and be consistent with the attributes for LLVM components.
