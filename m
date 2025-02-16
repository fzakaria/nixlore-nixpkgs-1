From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Sun, 16 Feb 2025 22:33:33 +0000
Message-ID: <382282.c2661650652@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2661650652
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~ 700 are from postgresql + extensions directly. That's the minimum any update to all major versions will always have.

Yeah, right. A little more than I would've guessed :( 

I removed the `postgresqlForTests` patch for now since it doesn't make a real difference.

@vcunat @mweinelt are you OK with staging-next? (~1.8k rebuilds for x86_64-linux - but will be more if we also do libpq here).

Re psql: I guess I'll apply the patch and pull the libpq update here, but this will have to wait until tomorrow.
