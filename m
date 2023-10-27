From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python31xPackages.polars is broken
Date: Fri, 27 Oct 2023 22:43:09 +0000
Message-ID: <263799.c1783585323@nixpkgs.nixlore.dev>
In-Reply-To: <263799@nixpkgs.nixlore.dev>
References: <263799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263799#issuecomment-1783585323
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on darwin by any chance ?

Ive just checked the recent cargo.toml and it looks like on darwin the allocator used is mimalloc

I think with passing this as a dependency it should improve the situatuion
Also, the package is in need of an update.

Im a little stretched at the moment, how interested are you in contributing ? (No pressure, im just asking in case you are)
If you are, i would be happy to help you get a PR merged.
