From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 01 Oct 2024 10:29:46 +0000
Message-ID: <344665.c2385417292@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2385417292
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be a strip in bintools:

https://github.com/NixOS/nixpkgs/blob/d78d09350ac7dfe503cf48cbc59764aef4157b9a/pkgs/development/compilers/llvm/common/bintools.nix#L32

(I'm assuming llvm-objcopy must be multi-call or something for it to be the target of the link.)
