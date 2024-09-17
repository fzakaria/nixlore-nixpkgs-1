From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9*: fix rpath on aarch64
Date: Tue, 17 Sep 2024 11:17:30 +0000
Message-ID: <342511.c2355390325@nixpkgs.nixlore.dev>
In-Reply-To: <342511@nixpkgs.nixlore.dev>
References: <342511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342511#issuecomment-2355390325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably get away with just updating 9.2.4 binary to 9.2.8. It would be interesting to see if that solves the problem since it may also just be the difference between binary and source built compiler. Then again, that this happens *just* on aarch64-linux is suspicious.
