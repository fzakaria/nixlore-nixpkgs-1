From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell.compiler: automatically populate from expressions in pkgs/development/compilers/ghc
Date: Sat, 08 Feb 2025 19:05:36 +0000
Message-ID: <378063.c2645905866@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063#issuecomment-2645905866
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is in a mergeable state and I've also done my best to document the code a little bit.

We could bikeshed a little about names, though these are all internal and can be changed at any time. Rules was mostly chosen to contrast Configuration which is already used for our overlays.
