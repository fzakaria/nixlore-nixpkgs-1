From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Thu, 16 Nov 2023 04:31:11 +0000
Message-ID: <267209.c1813773232@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1813773232
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @azuwis could you please test `nix build github:Madouura/nixpkgs/pr/triton-llvm#python3Packages.torch` on darwin?
> 
> `nix build github:Madouura/nixpkgs/pr/triton-llvm#python3Packages.torch` builds fine on aarch64-darwin.

Any chance you could test ``x86_64-darwin`` too?
If it works we can alter the ``torch`` commit.
AFAIK the main blocking factor *should* be ``libpfm``, so if you could test with removing it too that'd be great.
