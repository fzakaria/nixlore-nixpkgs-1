From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package maintainer inscription
Date: Wed, 02 Jul 2025 20:01:24 +0000
Message-ID: <421853.r2980466147@nixpkgs.nixlore.dev>
In-Reply-To: <421853@nixpkgs.nixlore.dev>
References: <421853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421853#pullrequestreview-2980466147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We generally want to add people to the maintainers-list *in the same PR* that they become a maintainer of a package. So either:
- Turn this PR into the PR where you add your first package, or
- Hold off for now and come back with this commit in another PR - where you add that package.

We don't merge unused maintainer entries.

Also see https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer.
