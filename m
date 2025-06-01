From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] opera: drop
Date: Sun, 01 Jun 2025 18:03:59 +0000
Message-ID: <411473.c2927633204@nixpkgs.nixlore.dev>
In-Reply-To: <411473@nixpkgs.nixlore.dev>
References: <411473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411473#issuecomment-2927633204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the [security expectations documentation](https://github.com/NixOS/nixpkgs/pull/405187) (that especially also applies for browsers) I think removing it in 25.05 is the right call to do.

Ah, I had not seen those, yet. They say:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

Since there is no committer in the maintainers list for Opera, that makes it easier to justify the removal, imho. "How active was the maintainer" is kind of subjective (although very clear here), but "not a committer in the list" is very objective.

I mean.. those security expectations are written for new packages precisely because they are considerations we take when removing packages as well. "It makes no sense to add a package, which we would immediately consider removing again". So the list kind of implies that those are sensible criteria for removal, too.
