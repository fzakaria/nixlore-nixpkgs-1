From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 14:55:52 +0000
Message-ID: <372170.c2627545595@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2627545595
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind doing one or two more things to make this usable beyond a simplistic example.

> I invite you to collaborate on _modular services_.

Maybe I wasn't clear that collaboration can happen on this branch, but merging it is a better signal, and more practical anyway.

------

@7c6f434c 

> a simpler design decision

I don't think we have to reverse-order things by complexity. This is an unproductive path to go down.

> I would expect the lack of guidelines on multi-service interaction to result in people doing composition completely outside the service definitions

That is a valid approach.

> while lack on guidelines on config files is likely to result in proliferation of the current non-composable practices.

It seems that you're trying to impose RFC 78 as a requirement, which is understandable because you've discussed that.
This RFC was "not stuck" (https://github.com/NixOS/rfcs/pull/78#issuecomment-876438334), but waiting for *someone* to play around with the ideas and code, of which I have given an example (https://github.com/NixOS/rfcs/pull/78#issuecomment-753487600) that could be used as a starting point. That was over 3 years ago and nobody come back to that thread to report their findings.
It would have taken a Sunday afternoon or whatever to play around with that, although that is of course just my perception.
I'd like to apologize for not reminding and encouraging you.

This context does not inspire me to block this work on discussions that may as well be held later. I know it's not _guaranteed_ to take another 3 years, but this is not a good indication.
We should get something in people's hands and we can iterate on it. If someone wants to change something after years because they don't see the cost/benefit today, that's fine. At least at that point we'll know that the system adds value, so the benefit is real and the slightly increased cost worth it. And of course you're free to improve this work at any time, before or after a merge.
tl;dr good > perfect
