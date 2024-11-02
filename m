From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 13:17:23 +0000
Message-ID: <352966.c2452987635@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2452987635
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we can somehow have an attribute somewhere, which would make it easy to do both at the same time?

I mean we have all information available for that.
I'm just not entirely sure where.

The easiest approach would be to add this to the respective files (i.e. `nixos/tests/postgresql.nix`), but this would be kinda awkward because we'd then have the `passthru` thing to create tests for a given version and all instantiated versions right next to it.

I don't know. I think I could also live with this approach though.
