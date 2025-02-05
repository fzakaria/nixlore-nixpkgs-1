From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: enable for freebsd and if native net/openbsd
Date: Wed, 05 Feb 2025 19:21:11 +0000
Message-ID: <369706.c2637830864@nixpkgs.nixlore.dev>
In-Reply-To: <369706@nixpkgs.nixlore.dev>
References: <369706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369706#issuecomment-2637830864
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope seems like python only cross-compiles for freebsd and not open/net (and I'd say making a patch large enough to fix the configure.ac unwise) so unless luarocks has a redundant dependency on python we can't enable it for all the bsds. I could always just amend it again to enable specifically freebsd and not the other bsds.
