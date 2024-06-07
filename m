From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Fri, 07 Jun 2024 04:48:17 +0000
Message-ID: <316919.c2153968051@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2153968051
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did try building ollama with rocm from nixpkgs revision `805a384895c696f802a9bf5bf4720f37385df547`, and it built fine for me, so it does seem likely that system/hardware constraints are the cause of these build failures.
> 
> Thus, the only possible fix that I can think of is enabling the nix cache for the rocm and cuda builds. I'll try to figure that out as soon as I can, but it'll probably take some time, I'd guess at least a week. Thank you for your patience and understanding.

I feel that the essential package need to be in cache.nixos.org or a cachix somewhere may be `rocblas`
