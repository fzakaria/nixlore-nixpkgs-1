From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Sat, 08 Jun 2024 20:41:30 +0000
Message-ID: <317251.r2105937292@nixpkgs.nixlore.dev>
In-Reply-To: <317251@nixpkgs.nixlore.dev>
References: <317251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251#pullrequestreview-2105937292
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise this makes sense to me. `-A64M` is beneficial in multi-threaded situations. As far as I'm aware, `Cabal` is single-threaded for our usecase while ghc (even with our current escaping mess) receives a `-j` flag.
