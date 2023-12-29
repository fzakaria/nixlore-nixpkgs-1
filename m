From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa2nix: update to work with Emacs HEAD
Date: Fri, 29 Dec 2023 10:25:30 +0000
Message-ID: <276943.c1871928339@nixpkgs.nixlore.dev>
In-Reply-To: <276943@nixpkgs.nixlore.dev>
References: <276943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276943#issuecomment-1871928339
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing the docs. I did find that info after the fact.

I wonder if there's some stricter automation that could prevent this sort of issue, e.g.

* Make ofborg add a more explicit "merge-prohibited" label that's hard to miss (bright red is not perceived the same by everyone)
* Produce a failing Actions check on the basis of the target branch and projected number of rebuilds
* Branch protection rules tied to one of the above, perhaps?

Effort spent on that automation might yield diminishing returns if the problems they mitigate are infrequent, I guess.
