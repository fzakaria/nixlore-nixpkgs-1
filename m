From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Thu, 05 Dec 2024 18:14:13 +0000
Message-ID: <361613.c2521096008@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2521096008
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't necessarily disagree. I was a bit frustrated when I made this issue, maybe not in the best state of mind.

That said, I still don't understand why `$PAGER` is being set. Isn't `$PAGER` being set meant to indicate that the user has made a choice? Clearly at least `jujutsu` thinks it has been set by a user.

Basically, I'm confused and trying to figure out the following:

1. Does `$PAGER` need to be set? Does something break without it set?
2. Is `$PAGER` supposed to be a user configuration setting? (That is to say, is this a bug on `jujutsu`'s side for assuming `$PAGER` represents the user declared preference?)
3. Is there a way to unset the `$PAGER` from the NixOS configuration? I haven't actually done a deep dive on terminal pagers, and I would prefer it stay that way to be honest. But it's more annoying when `$PAGER` is saying that I specifically want paging done with `less`.

As some additional context, I discovered this when I recently installed Arch Linux and realized that `jujutsu`'s paging was much improved.
