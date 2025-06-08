From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sun, 08 Jun 2025 08:42:52 +0000
Message-ID: <409013.c2953765666@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953765666
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how i feel about abusing known vulns to deprecate packages, but i suppose that could have worked.

> when Nixpkgs dropping gets too eager

Not sure this applies here. sdl2 was unmaintained basically since Torres dropped a bunch of maintenance, and even before then it was not super well maintained. We drop unused unmaintained packages. If you actually need SDL2_classic for something, you could have stepped up years ago. As it stands, there is no known hard breaks with sdl2-compat, and a couple weird behaviors that are half fixed already and/or don't impact many users (or packages). If you do have an issue, open an issue a report - now that sdl has maintainers, it might even be fixed! But unless you have an actual hard example of a break, i don't think it is ever too early to remove an unmaintained unused library package with no value of its own.
