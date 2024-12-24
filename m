From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Tue, 24 Dec 2024 13:35:08 +0000
Message-ID: <354270.c2561137693@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2561137693
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging with the following outstanding issues:

- GHC 9.12 packages barely work. This is also an issue on master and we'll chip away at it in the future, but we don't need to block this PR on it. Will need a new release of e.g. jailbreak-cabal: https://github.com/NixOS/jailbreak-cabal/pull/25
- GHC 9.8.4's HLS is broken. This will be solved by the next Hackage bump. Also an issue on master.
- Darwin is broken for GHC < 9.6. Tracked at #367686, also an issue on master.
- tasty-papi / mplayer-spot fail due to broken non-Haskell dependencies.
