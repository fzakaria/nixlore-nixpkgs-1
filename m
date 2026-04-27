From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Mon, 27 Apr 2026 14:30:46 +0000
Message-ID: <305958.c4327805887@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#issuecomment-4327805887
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and tested this a bit. It looks like the behaviour when testTargets isn't set is quite flakey. It only works with certain versions of `Cabal`. I can either make it more robust or just only allow this if the user is also using testTargets
