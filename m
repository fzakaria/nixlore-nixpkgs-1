From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa2nix: update to work with Emacs HEAD
Date: Fri, 29 Dec 2023 07:49:42 +0000
Message-ID: <276943.c1871817445@nixpkgs.nixlore.dev>
In-Reply-To: <276943@nixpkgs.nixlore.dev>
References: <276943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276943#issuecomment-1871817445
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Apologies, I've only opened PRs against `master` previously, but I think I understand the issue.
> 
> Don't feel so bad. This was a recent unwritten decision.

CONTRIBUTING.md linked in every single PR says: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds

> Furthermore, if the change causes a mass rebuild, use the appropriate staging branch instead 

> As a rule of thumb, if the number of rebuilds is over 500, it can be considered a mass rebuild.

There is nothing recent about this, it's been the policy for years. While I also don't blame @purcell for this (they didn't press the merge button, and trying to catch these issues is why we do reviews), it's surprising to me that an ex-committer to nixpkgs would claim this is a "recent unwritten decision".
