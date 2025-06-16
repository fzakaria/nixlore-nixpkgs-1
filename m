From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 13:04:14 +0000
Message-ID: <295973.c2976579115@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-2976579115
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To repeat, _there is no feedback loop_ if the PR author halts work and no one can push to the branch.

Sure, you might see it as a workaround to have a committer push, but at that point it's strictly better to create a new PR cherry-picking the commits here and giving credit to the original author/PR. The PR repo could get deleted in this case, or the checkbox to allow maintainer pushes may be disabled, vs. a new PR where you can actually work on the PR and get feedback like a normal PR.

TBH the controversy here mystifies me, pretending a dead PR isn't dead makes no sense, and I pity the PR author's inbox if they no longer want to engage with nixpkgs in this context.
