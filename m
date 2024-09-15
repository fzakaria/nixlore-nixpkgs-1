From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sun, 15 Sep 2024 18:07:16 +0000
Message-ID: <341831.c2351707687@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#issuecomment-2351707687
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the Hydra override may also need to go in release-python.nix, although I’m not sure.

There is at least some olm bindings for python, so yes it's worth looking into.

> I think we should split it into another PR, [...] and I wouldn’t want this otherwise‐uncontroversial PR to be held up by that

Uhm, there's not much point in having these minor changes if Nheko remains quite inaccessible. I think they can wait.

> although I’ll emphasize again that I’m not at all opposed to it myself. 

Ok, understood.

> About the vulnerability message: I’d be open to ways to make it more accessible and less technical, but it is a difficult situation.

I wouldn't change the message now, it's probably too late and we risk creating more confusion.

> It’s been very unpleasant to deal with as a downstream, where my priority is making sure users are informed and warned about potential security vulnerabilities and maintenance issues in libraries they may be depending on for security and privacy

Since the issue is very technical, I would have preferred if the security team had made a stronger decision: either disregarding the vulnerability reports or marking individual packages as unsafe. But if even the "experts" are not agreeing on this issue, I can't blame you.

> may have made me more snappy than I should have been in response to this one, especially if you hadn’t seen the full context of the prior discussion, so I’m sorry for that.

I understand, no problem.

> Hopefully the client ecosystem will move to vodozemac sooner rather than later and we won’t have to worry about it any more…

Yes, I think most already did, unfortunately that's not the case for Nheko.
