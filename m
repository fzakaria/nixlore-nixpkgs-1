From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.doctest: Skip failing cabal-doctest tests
Date: Tue, 13 Aug 2024 00:00:34 +0000
Message-ID: <333379.c2285096095@nixpkgs.nixlore.dev>
In-Reply-To: <333379@nixpkgs.nixlore.dev>
References: <333379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333379#issuecomment-2285096095
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `master`, I've confirmed that the following haskell packages fail to build:

- monad-schedule
- rhine
- tasty_1_5_1 (deprecated on hackage in favor of tasty-1.5?)
- lzma
- doctest

On this PR, I've confirmed that the following haskell packages build:

- monad-schedule
- rhine
- tasty_1_5
- lzma
- doctest

Thanks for these fixes!
