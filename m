From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Sat, 04 Jan 2025 21:35:35 +0000
Message-ID: <370456.c2571417811@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2571417811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy That's weird, by manually using the review request UI to check individually, I figured out that among the maintainers that would've been requested for that PR, only the user @pleshevskiy can't be requested for a review, even though [they're a repo collaborator as part of the Nixpkgs maintainers team](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers?query=pleshevskiy). The account looks "archived", but GitHub provides no such feature, and https://api.github.com/users/pleshevskiy doesn't show anything odd 🤔. I've also messaged pleshevskiy on Matrix to ask for help.

Your assumption was correct, see the same PR with the fix applied:

https://github.com/NixOS/nixpkgs/actions/runs/12613829223/job/35152198458?pr=370749

It only fails for pleshevskiy.

(It also shows we need to apply a limit - we requested review from all 30 potential reviewers there)
