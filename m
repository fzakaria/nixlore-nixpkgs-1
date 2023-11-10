From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 15:43:43 +0000
Message-ID: <263048.c1805965346@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1805965346
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. Then someone has to add darwin support to `openai-triton-llvm`. I imagine `python311Packages.torch` doesn't even work on `aarch64-linux` now.

https://github.com/NixOS/nixpkgs/blob/2e6aa8fc5dc11a704305e5c4357b02924347d680/pkgs/by-name/op/openai-triton-llvm/package.nix#L120-L123
