From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Sat, 15 Mar 2025 15:35:30 +0000
Message-ID: <390147.c2726746146@nixpkgs.nixlore.dev>
In-Reply-To: <390147@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#issuecomment-2726746146
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your initial thoughts!

> Anything else?

treefmt-nix has a much larger scope than what is proposed in this PR. For example, it provides sane configuration for many formatting programs. On the other hand, this PR is focused solely on defining `treefmt.toml` in an rfc42 structural style.

treefmt-nix is great at what it does, and I personally use it whenever I need a non-trivial treefmt config.

Offering simple wrappers and structural settings feels within scope for nixpkgs and (imo) shouldn't necessarily require external dependencies like treefmt-nix or flake-parts.

Perhaps at some point this could be done in such a way that treefmt-nix can also build on top of the impl here? Although I don't think that should be our _first_ consideration.
