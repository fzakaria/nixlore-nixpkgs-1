From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Wed, 09 Oct 2024 20:35:56 +0000
Message-ID: <336261.c2403383085@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2403383085
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also did have a mass ping earlier with https://github.com/NixOS/nixpkgs/pull/346556, but because the base branch got adjusted within 10 seconds, CI didn't get to the nice error message: https://github.com/NixOS/nixpkgs/actions/runs/11261663743/job/31315595008. (Edit: I wrote [a change to fix this](https://github.com/NixOS/nixpkgs/compare/master...tweag:nixpkgs:codeowners-determinism), but I don't think we actually want that in practice)

The codeowner check job also failed because the `/merge` ref didn't exist anymore: https://github.com/NixOS/nixpkgs/actions/runs/11261666327/job/31315601456#step:6:59. I'm looking into whether it's possible to not fail like that. Edit: I don't think it's easily doable but also not really necessary.
