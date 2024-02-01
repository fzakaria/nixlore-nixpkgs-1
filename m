From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Thu, 01 Feb 2024 22:14:49 +0000
Message-ID: <280592.r1857766363@nixpkgs.nixlore.dev>
In-Reply-To: <280592@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#pullrequestreview-1857766363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops didn't want to force push here yet before I got confirmation first (asked you in PMs), I undid that for now. Mainly I'm suggesting to clean up the Git log, but also to split the `bash` stuff into a separate PR, because it's a bit trickier to get right.

I made the changes in [this branch](https://github.com/tweag/nixpkgs/tree/write-shell-application-options), the diff to your current branch is [here](https://github.com/tweag/nixpkgs/compare/write-shell-application-options-prev..write-shell-application-options). Let me know if it sounds good to push like that.
