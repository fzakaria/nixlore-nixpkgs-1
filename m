From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Tue, 10 Jun 2025 12:28:37 +0000
Message-ID: <378214.c2959012901@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-2959012901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly considered whether to only show this hint when the package is in fact in by-name, but [this comment](https://github.com/nix-community/nixpkgs-update/pull/440#issuecomment-2301806648) indicates that there is value in suggesting this more often and having it fail, thus motivating maintainers to move their packages.

I now also see that https://github.com/NixOS/nixpkgs-merge-bot/issues/147#issue-2815013470 was specifically about non-bot PRs. I think the value for those is much lower, because, as mentioned earlier, a committer will already be aware of the PR. Thus a simple approval of the maintainer would allow *them* to merge it.

I'll close this as not-planned, I don't see the effort to implement it worth it. Please re-open if you think otherwise @pbsds.
