From: "CrepeGoat" <CrepeGoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `libdevil` on `x86_64-darwin`
Date: Mon, 06 May 2024 18:29:22 +0000
Message-ID: <309078.c2096656895@nixpkgs.nixlore.dev>
In-Reply-To: <309078@nixpkgs.nixlore.dev>
References: <309078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309078#issuecomment-2096656895
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just built the latter locally on Darwin and its dependency tree does not include `libdevil`.

Interesting. Tbh trying to build `jellyfin` is the only reason I found this error and submitted this bug in the first place. Any idea what the discrepancy between your and my experiences might be? E.g.:

- maybe it's not a dependency for your darwin version but it is for mine?
- are we on the same version of `nixpkgs`?

_Note: I'm neither a jellyfin nor darwin nor nix expert, any suggestions are very welcome._
