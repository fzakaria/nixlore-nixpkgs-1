From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats.libraries.bats-detik: 1.3.0 -> 1.3.2
Date: Fri, 06 Sep 2024 13:30:06 +0000
Message-ID: <338040.c2334060424@nixpkgs.nixlore.dev>
In-Reply-To: <338040@nixpkgs.nixlore.dev>
References: <338040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338040#issuecomment-2334060424
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ehi @szaffarano indeed you are right it's broken in nixos-unstable.
I don't understand how it's possible since the ofborg CI build everything correctly for all the arch. 
And the upstream did not force pushed another tag with the same version, the 1.3.2 is linked to the latest main branch commit and to a 2 months old PR.
- https://github.com/bats-core/bats-detik/releases/tag/v1.3.2
- https://github.com/bats-core/bats-detik/commit/cc98de008c35d6d1f9cb0cc14e4627395516d272
- https://github.com/bats-core/bats-detik/pull/47

I really do not understand how this could be possible without hijacking the upstream repo.
