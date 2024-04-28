From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 11:56:47 +0000
Message-ID: <292468.c2081450275@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081450275
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From that point of view, wouldn't it make more sense to deprecate the mkDerivation rec { ... } antipattern instead?

I like that idea! Nonetheless `rec` has a long way to become really deprecated, and a truckload of people will never change to it except if the manual says it should.

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+makeoverridable

I love the solution from [Best Practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) guide, but no one is ready for the elegance of self-reference yet :( 

> (lsp diagnostics)

Too dependent on tooling.

A "true" solution would be a new keyword.
