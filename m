From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 09:09:49 +0000
Message-ID: <341058.c2421922229@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2421922229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it troublesome to format at this time?

Always is, but "we" have mostly agreed to do it at some point for each file.

> Why does it "at least" need to be in another commit?

That way it can be added to https://github.com/NixOS/nixpkgs/blob/master/.git-blame-ignore-revs, improving the DX for those doing the hard work of figuring out why this PR broke their stuff.
Could you do that?

> prevent spending time in PRs discussing

Funny how that works, but it's fine. No need to re-litigate the formatting decision
