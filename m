From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Sat, 04 Jan 2025 07:09:12 +0000
Message-ID: <370456.c2570440348@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2570440348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy That's weird, by manually using the review request UI to check individually, I figured out that among the maintainers that would've been requested for that PR, only the user @pleshevskiy can't be requested for a review, even though [they're a repo collaborator as part of the Nixpkgs maintainers team](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers?query=pleshevskiy). The account looks "archived", but GitHub provides no such feature, and https://api.github.com/users/pleshevskiy doesn't show anything odd :thinking:. I've also messaged pleshevskiy on Matrix to ask for help.
