From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.4.3 -> 2.7.0 (WIP)
Date: Tue, 20 Aug 2024 08:49:16 +0000
Message-ID: <335824.c2298320318@nixpkgs.nixlore.dev>
In-Reply-To: <335824@nixpkgs.nixlore.dev>
References: <335824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335824#issuecomment-2298320318
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merging this pull request should probably be hold off until a compatibility release 2.1.1 of the standard library [has been published](https://github.com/agda/agda-stdlib/issues/2461) (thereby rendering the cherry picking superfluous).

Agda will update when https://github.com/NixOS/nixpkgs/pull/335932 is merged anyway, as always. I don't think we should hold up the Haskell merge cycle. Ideally, Agda updates would be handled separately from Hackage, but this has still not been implemented.
