From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 15:54:03 +0000
Message-ID: <263048.c1805981273@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1805981273
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh. Then someone has to add darwin support to `openai-triton-llvm`. I imagine `python311Packages.torch` doesn't even work on `aarch64-linux` now.
> 
> https://github.com/NixOS/nixpkgs/blob/2e6aa8fc5dc11a704305e5c4357b02924347d680/pkgs/by-name/op/openai-triton-llvm/package.nix#L120-L123

This is an artifact from ``rocm-llvm-llvm`` that I basically copy/pasted to ``openai-triton-llvm``.
We can probably rethink the broken modifier in this case.
