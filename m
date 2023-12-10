From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: optional formatting of Caddyfile
Date: Sun, 10 Dec 2023 16:00:25 +0000
Message-ID: <266145.c1849003956@nixpkgs.nixlore.dev>
In-Reply-To: <266145@nixpkgs.nixlore.dev>
References: <266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266145#issuecomment-1849003956
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One advantage of _some_ processing is that bad configurations lead to failed builds. If the module called `caddy adapt` then invalid configurations would result in build failures. Perhaps this is what `caddy fmt` was meant to do.

That's worth keeping. I'd happily scrap the formatting yet keep the assert.

Whatever the case, it seems this PR is no longer the right solution.

As for not pinging a maintainer… how do I find the module maintainer? I asked about this in matrix, got an inconclusive response, figured I should do some testing of the actual pr (rather than the overridden module I've been using) and then didn't come back to it.
