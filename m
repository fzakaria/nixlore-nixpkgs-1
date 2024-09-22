From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add passthru.binlore for passwd
Date: Sun, 22 Sep 2024 21:03:02 +0000
Message-ID: <342536.c2366964226@nixpkgs.nixlore.dev>
In-Reply-To: <342536@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536#issuecomment-2366964226
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may have to iterate a bit towards standards that maximally-please everyone around these (please bring up any objections/improvements you see), but I think a good starting place (until we figure out how to ~pin/test these assertions against a command's source/docs) is leaving a comment with breadcrumbs about what we have/haven't checked and did/didn't find.

That make sense. I pushed new versions of my three binlore-related PRs that add comments about how I determined that commands could not execute their arguments.

> For "cannot" verdicts, I think I'm _most_ interested in preserving how far down the usual chain of help/usage > man page > source we've looked. (For "can" verdicts I think it's helpful to know
>
> I've seen commands exec args that aren't documented in their short usage or man page. I don't want to _compel_ source spelunking until we figure out how to ~maintain the associated knowledge, but knowing when a human has/hasn't confirmed a verdict in the source should make it easier for us to do so later without duplicating time-intensive work.

Wow. That sucks that there are projects with undocumented exec args.
