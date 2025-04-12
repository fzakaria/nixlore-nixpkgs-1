From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pulumiPackages: update
Date: Sat, 12 Apr 2025 12:47:40 +0000
Message-ID: <394166.c2798819320@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-2798819320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those commits are quite big again. Any chance to split things up into a bit more reviewable pieces? Looklng at the first commit only, so far, it seems like a complete rewrite of the package... and then some more.

For example, those two are independent changes already:

> Updates all packages in pulumiPackages package set.
> Updated packages use buildGoModule instead of an internal mkPulumiPackage helper.

And then another update script, a split python package etc.

Also, I am missing the motivation for removing `mkPulumiPackage` in the first place. Why's that?
