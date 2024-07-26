From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] haskellPackages: update stackage and hackage
Date: Fri, 26 Jul 2024 21:24:51 +0000
Message-ID: <327219.c2253527630@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219#issuecomment-2253527630
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should drop the Haskell implementation of wstunnel, the author rewrote it in rust and doesn't maintain the Haskell implementation anymore.

We have packaged the new rust implementation and that's what the top-level attribute is also pointing at. This package does indeed fail to build on Darwin because of a missing Darwin-specific dependency. I'm on holidays without my laptop for two weeks, I can fix that when I'm back home, but that shouldn't block this PR. It's failing on master too.
