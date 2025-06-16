From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Mon, 16 Jun 2025 12:28:21 +0000
Message-ID: <416089.c2976468058@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-2976468058
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative could be making a `stdenv` adapter similar to `useMoldLinker`. This can then be used in a more targeted manner for just GHC in theory. (You could also try this with mold though I don't know how well it'd work with GHC.)
