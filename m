From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Thu, 16 Nov 2023 02:39:33 +0000
Message-ID: <267209.c1813700139@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1813700139
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azuwis could you please test `nix build github:Madouura/nixpkgs/pr/triton-llvm#python3Packages.torch` on darwin?

`nix build github:Madouura/nixpkgs/pr/triton-llvm#python3Packages.torch` builds fine on aarch64-darwin.
