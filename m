From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 17:23:00 +0000
Message-ID: <292993.c1987301132@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987301132
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regarding [32badde](https://github.com/NixOS/nixpkgs/commit/32badde1f653b338314378e8918b036f538ea8ad): I'm not sure I understand the rationale behind moving things around there.
> [...]
> After this change, I just need to do this:
> [...]
> Another thing is, that with the old structure someone could theoretically come up later and add some version specific arguments in `default.nix`. [...]

I just added those reasons to the commit message, too, to make it easier for the next person reading that commit.
