From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Thu, 16 Nov 2023 14:12:03 +0000
Message-ID: <267209.c1814509761@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1814509761
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @ofborg build python3Packages.torch
> 
> Why is torch failing on `aarch64-darwin` with `openai-triton-llvm` (???) being marked broken on it? Any `torch` `-darwin` platforms shouldn't be pulling this. Is this an ofborg bug?

On this branch `python3Packages.torch` evals on darwin but on master it doesn't. You can test by adding `--system aarch64-darwin` to any nix command.
