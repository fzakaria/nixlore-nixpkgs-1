From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Thu, 19 Sep 2024 12:59:48 +0000
Message-ID: <342369.c2360922489@nixpkgs.nixlore.dev>
In-Reply-To: <342369@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#issuecomment-2360922489
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Odd. I tested it there as well. But I get a different hash, too:

That's the out hash though, not the `.drv` hash.

> Are you testing aarch64 or x86-64 for darwin?

aarch64-darwin.

> Never seen that before. Hmm...

Lix on my work Mac works, so either some weird impurity or a Nix 2.24 problem.

But let me rebuild on the community builder.
