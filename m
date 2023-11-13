From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: by-name check failures are an illegible mess
Date: Mon, 13 Nov 2023 03:46:16 +0000
Message-ID: <266930.c1807432922@nixpkgs.nixlore.dev>
In-Reply-To: <266930@nixpkgs.nixlore.dev>
References: <266930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266930#issuecomment-1807432922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs I really don't appreciate your tone on these issues

I mean do you want to read what's shown in the screenshot above?

I sorta don't appreciate the way the `pkgs/by-name` checks have morphed into a gatekeeping mechanism, and I'm particularly peeved about the fact that we spent ~2 hours on IRC discussing how to make all of this *deterministic* and *not github-dependent* -- a discussion where we clearly seemed to agree on the way forward.  Then you just sort of ignored all of that, implemented the checks in github-ese, and didn't let me know or even request a review.

So yeah, there are a lot of things I don't appreciate about what's going on with the `pkgs/by-name` checks.
