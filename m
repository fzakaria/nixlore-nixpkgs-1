From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Sun, 27 Apr 2025 21:22:39 +0000
Message-ID: <401335.c2833646777@nixpkgs.nixlore.dev>
In-Reply-To: <401335@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#issuecomment-2833646777
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for addressing #119244.
> 
> Considering that we already have `boot.kernel.sysctl` that provide mapping for each kernel parameters, is it worth the effort to add another module implemented in a similar manner?

I took back what I said about `boot.kernel.sysctl`. It might not work for zswap. See https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2833621636 for detail.
