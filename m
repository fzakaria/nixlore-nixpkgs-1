From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Thu, 16 Nov 2023 17:53:45 +0000
Message-ID: <267209.c1814958678@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1814958678
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, eval looks fine:
> 
> ```
> ❯ nix eval github:Madouura/nixpkgs/pr/triton-llvm#legacyPackages.aarch64-darwin.python3Packages.torch.outPath
> "/nix/store/rjil2kzg3jz0vqywbf8mlm7v4v2bmfw8-python3.11-torch-2.0.1"
> ❯ nix eval github:Madouura/nixpkgs/pr/triton-llvm#legacyPackages.x86_64-darwin.python3Packages.torch.outPath
> "/nix/store/9afb5lvw0ifr9jcdn9ilv2hhlrwdil7p-python3.11-torch-2.0.1"
> ```
> 
> @Artturin why does ofborg care about whether torch evals on master?

It doesn't, I just said it because @Madouura thought it was broken on this branch too.
