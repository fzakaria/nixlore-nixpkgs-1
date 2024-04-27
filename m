From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R: 4.3.3 -> 4.4.0
Date: Sat, 27 Apr 2024 08:12:00 +0000
Message-ID: <306933.c2080411290@nixpkgs.nixlore.dev>
In-Reply-To: <306933@nixpkgs.nixlore.dev>
References: <306933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306933#issuecomment-2080411290
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping CRAN packages seems to be out of the question for now, as I do it on a fork of mine, and the CI has been failing since yesterday. Something seems to be going over at CRAN and we might need to wait for it to get fixed see:

https://stat.ethz.ch/pipermail/r-devel/2024-April/083377.html

Putting this to draft in the meantime, as R 4.4.0 requires latest MASS and Matrix which are marked as broken if we try to bump the CRAN packages set (see https://github.com/rstats-on-nix/nixpkgs/commit/6a1c5c8dfac8b0f96fce39396fea64b578b2c467)
