From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ingrid-core: init at 1.3.1
Date: Fri, 28 Feb 2025 21:45:02 +0000
Message-ID: <372015.rc1976042295@nixpkgs.nixlore.dev>
In-Reply-To: <372015.patch.25f3372d196b@nixpkgs.nixlore.dev>
References: <372015@nixpkgs.nixlore.dev> <372015.patch.25f3372d196b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372015#discussion_r1976042295
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

It seems like your editor applied auto-formatting to the maintainer-list.nix file in the first commit. This won't fly.

Make sure only the changes you intend to make show up here.

You'll need to rebase your branch, look up "git rebase" if you don't know how. Then squash the commit that fixed the formatting into the first commit.

This also applies to the other commits - they should all end up in the second commit, which inits the package.

There should be no merge commit in the PR afterwards either.
