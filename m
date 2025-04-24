From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Thu, 24 Apr 2025 20:40:03 +0000
Message-ID: <401552.r2792441809@nixpkgs.nixlore.dev>
In-Reply-To: <401552@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#pullrequestreview-2792441809
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have three wishes:

1. Can you use overrideCabal to update the version number to "unstable-<date-of-commit>".
2. Un-matching base bounds are very common and often can be fixed with a jailbreak. I’d suggest rephrasing the comment, to "last release of accelerate is from 2020 and incompatible with our ghc" (I’d love it to be more specific than that but it didn’t see the build error you mentioned.)
3. When changing the version can you maybe add an assert on the current version number so that we get an error on the next hackage release and can drop the override.
4. Bonus points for linking an upstream issue asking for a release.
