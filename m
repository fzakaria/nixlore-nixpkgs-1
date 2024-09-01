From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*: use matching CLANG & CC on Darwin with LLVM
Date: Sun, 01 Sep 2024 14:07:03 +0000
Message-ID: <338782.c2323354924@nixpkgs.nixlore.dev>
In-Reply-To: <338782@nixpkgs.nixlore.dev>
References: <338782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338782#issuecomment-2323354924
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified compilation of crypton with GHC 9.0.2 and 8.10.7. Note that the tests with 9.0.2 still fail due to https://github.com/kazu-yamamoto/crypton/issues/35.
