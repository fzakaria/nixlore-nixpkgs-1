From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Sun, 07 Jul 2024 14:09:25 +0000
Message-ID: <318614.c2212463838@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2212463838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging a few potential reviewers:
- @reckenrode @toonn were involved with #322497 recently, which did the same thing on a much smaller scale.
- @ShamrockLee @jtojnar are involved with #299622, which would be superseded in parts by this.
- @globin is involved with #263773, which contains changes for cmake's and meson's setupHooks, too.
- @artturin @roberth were involved with #175649 a while back, adding the structuredAttrs support to stdenv, that this PR is building on.

As I wrote above, the first 5 commits are the most interesting to review for me at this stage. The other commits are showing how those changes will be used for all the different setup-hooks, but I'd be happy to split those off to other PRs if wanted.
