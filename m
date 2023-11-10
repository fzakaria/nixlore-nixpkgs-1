From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] haskellPackages: update stackage and hackage
Date: Fri, 10 Nov 2023 00:27:24 +0000
Message-ID: <262645.c1804885624@nixpkgs.nixlore.dev>
In-Reply-To: <262645@nixpkgs.nixlore.dev>
References: <262645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262645#issuecomment-1804885624
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thielema 

> I have released a work-around in the Haskell bindings to Hackage. The tests of coinor-clp should work, again.

I didn't update our `haskellPackages.coinor-clp` version in this PR (and it doesn't look like there was a commit fixing it), but it is now compiling correctly.

My guess is that the underlying COIN-OR/Clp C++ library was updated fixing the problem?

(Gotta love when QuickCheck in Haskell is able to find problems in the underlying C/C++ libraries :smile: )
