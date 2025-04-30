From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 30 Apr 2025 13:39:49 +0000
Message-ID: <327982.c2842019264@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2842019264
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is required for "stable"?

Most Probably no longer in beta and official released stable, which following the Firefox forks security policy of 72hrs or less.
 
> At the time of the rollback that caused the security concerns zen was alpha. So you could argue that perhaps problems were to be expected.

Well yes, but also we have had a lot of issues as well so it had to be reverted and several developers said no to shipping so no proper approvals.

> But it is now in beta, and has been in beta for a while now. Is beta not considered to be stable enough?

I think perhaps not, but I will start chatting to @emilazy and @mweinelt in matrix to consider a reconsideration.

> Or maybe the release tag is not relevant, what we need is good policy for security updates on a stable branch? I suspect we don't have that yet.

Well they have had a history that I won't get into detail of security issues, breakages that could cause hydra to break and etc it's just not worth shipping as of right now and many developers could agree.

> Or maybe the developer has to be able to demonstrate that they can deal with security issues - when they occur - in a prompt and efficient manner?

Yes that also does help in the consideration of shipping to nixpkgs.
