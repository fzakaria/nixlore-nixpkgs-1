From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Wed, 06 Nov 2024 10:55:17 +0000
Message-ID: <353707.rc1830817851@nixpkgs.nixlore.dev>
In-Reply-To: <353707.rc1829606860@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.rc1829606860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1830817851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-listen-addresses.nix b/nixos/tests/postgresql-listen-addresses.nix

> Do you think it would be relevant to test the behavior of these options with all PG versions ?

No, I don't think so. But I haven't made up my mind about where to draw the line, yet.

The "and make sure to run them against all PG versions" was meant as a description for that PR, not necessarily as a requirement for this one.

The requirement is\*, that we have it in the same folder eventually, so that we're getting pinged via `ci/OWNERS` :)

\* And that we have it working nicely via passthru, but you already have that in principle, I think. Just avoiding the long relative path would be good (see my PR, too, for how to).
