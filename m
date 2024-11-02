From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 14:50:03 +0000
Message-ID: <352966.c2453013616@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453013616
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that we want a `nixos/tests/postgresql` subtree anyways, how about we add a `default.nix` in there that adds attributes for each test-case and for each version?

That sounds good, yes.

> Does that sound reasonable? Are you interested in doing that? Otherwise, I'd be willing to take over soonish (at least not today).

Yeah, I'll do that.

The one thing that will still not be possible with that is to build all non-broken extensions for one (or all) postgresql version at once, possibly even including **their** tests (which might not always be in `nixos/tests/postgresql`, because they are defined in the package itself).
