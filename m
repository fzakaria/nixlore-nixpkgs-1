From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Sat, 02 Aug 2025 13:28:26 +0000
Message-ID: <387072.c3146502276@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3146502276
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is as with everything else in life a balance to strike: In either extreme you have 10 unrelated changes bunched together in a single PR, where any one of them risks blocking the merge. On the other extreme end is when a change is [salami-sliced](https://en.wikipedia.org/wiki/Salami_slicing_tactics)/split across 10 different PRs which each change a single line. In this extreme the intended overall change as a whole is totally lost for the reviewer.

I champion keeping PR scopes narrow as (1) a means to disincentivize nits, and to (2) focus the review and make each change easier to merge. This should result in higher code velocity. Whenever I get a request from a reviewer to fix something unrelated i usually go "sure" and split that of to a second PR.
