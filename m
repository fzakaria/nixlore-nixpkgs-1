From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Sat, 12 Jul 2025 21:27:00 +0000
Message-ID: <389055.c3066059934@nixpkgs.nixlore.dev>
In-Reply-To: <389055@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#issuecomment-3066059934
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange Woo you are throwing some wild accusations here... I don't even know what I did wrong causing you to drop your maintainership in #368919.

I intentionally kept the accusations and my reasons for my removal out of #368919. I kept it about as vague as possible publically and only told a few, including the Caddy core team in the internal Slack.

You gave this PR here a self-merge deadline of two weeks, 5 days ago, in <https://github.com/NixOS/nixpkgs/issues/389016#issuecomment-3044568177>. I don't have anything against you personally. And neither self-merges nor deadlines are inherently bad. In fact, communicating about your intent to get this merged and giving a decent amount of time for others to react, like you did, is laudable.

But seeing that things continue to get worse, and, without trying to be mean, cluelessness at times, for the last few months and then seeing this PR about to get merged is what made me comment.

Note how my comment isn't a proper review and I didn't really suggest anything either. It was mostly a vent, the final straw, a means to make it public "yeah, that ain't it". The ship already sailed long before that.

> My first contribution to caddy package/module was in https://github.com/NixOS/nixpkgs/pull/358586 (review) and https://github.com/NixOS/nixpkgs/pull/368657 (some doc related changes).

Yep, those two played a role. No time traveling involved.

> After those two, I only have [update related](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+caddy+author%3Astepbrobd+is%3Aclosed) changes to caddy. I'm not sure how these generic changes (dare I say) might've triggered you, and claim:

Note how I wrote "You played a role". You were not the sole reason, no worries.

Maybe something actionable for once, since you happen to get the commit bit over the last few months (congrats btw):

Wait for maintainers of a given package to review and don't just code-drop a bunch of fragile and/or complex code without an ACK from them onto them. They are the ones that have to maintain that after you hit merge. Something like #358586 has years of history and NACK over NACK again and again for good reasons and happened to be merged within roughly a month. Not a single Caddy maintainer at the time reviewed this.

I would prefer if we kept it at that. I don't want to retroactively go through each change that has happened in Caddy since and NACK every flaw of it and a bunch of "I could have told you that this will cause issues". This is nixpkgs at the end of the day.

I lost the motivation to work on Caddy in nixpkgs. And I am perfectly aware that if that wouldn't be the case and we would instead work together, things would probably look and work out a lot better.

I would have preferred that, but I just can't do that anymore. Maybe some time in the future, but surely not in the near future.
If anything, sorry for throwing you under the bus, even if I honestly don't have that much faith in the current quasi-maintainers. This must have come very suddenly and out of the blue for you in particular.
And even if you somehow managed to contribute to the reasons, I don't assume any malicious intent. Neither now nor back in 2024 nor sometime in between. The same goes for all the others that may or may not play a role in this.

---

PS: You might want to reconsider the `CADDY_ADMIN` environment variable for this PR here.
