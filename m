From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Wed, 23 Apr 2025 00:17:59 +0000
Message-ID: <352214.c2822760886@nixpkgs.nixlore.dev>
In-Reply-To: <352214@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#issuecomment-2822760886
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rafaelrc7: Thanks for the review, though I'm afraid both of us ended up wasting our time. There are plenty more issues with packaging mods than I initially expected: - Several mods just panic due to the length of the /nix/store path. - There is no consistent package layout for mods, which means at best we'd need a brand new fetcher that can account for the diverse formats Starsector mods come in. - A lot of mods don't have a persistent download link. I've left this as a draft PR to keep this initial work stored somewhere, but I no longer think it's viable to package Starsector mods as Nix packages.

I see, well, that is a bummer. I did test with a few mods, but probably not enough (I usually play vanilla). If it is hopeless, I guess you could just close this PR. However, the other stuff you did in 70a427a3d9d027f77f973a479786c59125f29d6e is still valuable, and you could open a PR for that. However, I would wait for #400925 to be merged first.
