From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Thu, 18 Jul 2024 19:54:48 +0000
Message-ID: <328229.c2237455069@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2237455069
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I really like the hook-logging PR, but it _is_ too much spam at the moment.

There are essentially two ways to go, as I see it.

1. Revert https://github.com/NixOS/nixpkgs/pull/310387 and leave a stub with a pointer to it in the stdenv -- "if you're interested in getting more logging, try this!". This is the easy option.
2. Keep the hook logging under some other Nix environment variable. `NIX_DEBUG` was suggested on Matrix. I don't have a good sense for what the right choice is, and what's exposed through all the various ways Nix derivations are realized.

Any others?
