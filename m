From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 15:19:50 +0000
Message-ID: <411709.c2916738653@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916738653
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we'd need that, because the CI job would still fail (?). Once this is fixed, the job would pass... so CI paid attention to that matter!

Yeah, I was imagining something like the checkbox that's already on the automated backports: "I certify that this is kosher" which mostly gets ignored but can be checked by the savvy or rule-followers.

It's pretty low value. What I'm trying to get at is something that others can see that indicates the difference between inattention to detail (the CI failed but was ignored) and intentionality (the CI failed, and I'm telling everyone there's a reason that's OK.) Today only a few (like yourself!) comment to let the reviewer know what's up. My appreciation of your care is what prompts the suggestion.
