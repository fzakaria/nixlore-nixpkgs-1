From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add passthru.binlore for passwd
Date: Fri, 20 Sep 2024 13:51:23 +0000
Message-ID: <342536.c2363792548@nixpkgs.nixlore.dev>
In-Reply-To: <342536@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536#issuecomment-2363792548
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may have to iterate a bit towards standards that maximally-please everyone around these (please bring up any objections/improvements you see), but I think a good starting place (until we figure out how to ~pin/test these assertions against a command's source/docs) is leaving a comment with breadcrumbs about what we have/haven't checked and did/didn't find.

For "cannot" verdicts, I think I'm _most_ interested in preserving how far down the usual chain of help/usage > man page > source we've looked.

I've seen commands exec args that aren't documented in their short usage or man page. I don't want to _compel_ source spelunking until we figure out how to ~maintain the associated knowledge, but knowing when a human has/hasn't confirmed a verdict in the source should make it easier for us to do so later without duplicating time-intensive work.

You can see some examples of what I've been doing so far in https://github.com/search?q=%2Fbinlore.synthesize%2F+repo%3Anixos%2Fnixpkgs+-path%3A**%2Fbinlore%2F**&type=code (and also see that I broke my own rule in linuxquota... 😊).

Edit: this also applies to your other open lore PRs. If you ping/review-request me when you update those I'll try to get/stay on the ball with respect to reviewing myself and then poke a committer about all of them.
