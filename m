From: "adamtrain" <adamtrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] litterbox: init at 1.9
Date: Sat, 02 Dec 2023 05:08:40 +0000
Message-ID: <271512.c1837042851@nixpkgs.nixlore.dev>
In-Reply-To: <271512@nixpkgs.nixlore.dev>
References: <271512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271512#issuecomment-1837042851
X-GitHub-Login: adamtrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha, I suppose it triggered a review request from me because I am the maintainer, even though I triggered the backport. I spent a while trying to find another example of this happening, and notice:

1. For 23.11 there is no such example (makes sense, it's so recent)
2. Of the few older PRs marked as backport-release-23.05 that also init a package, all of them got the backport label in the initial PR, not a subsequent one as is the case here.

Consequently I'm not sure, but seeing as how I've tested the package locally on my local 23.11, I guess I should approve this, even though it's... my own request? So it doesn't mean much. I'll do it anyway just to indicate that I've tested it works as expected, I guess.
