From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 12:40:28 +0000
Message-ID: <318599.c2210808305@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2210808305
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, you don't get to make this "about our users", if your production deployments run on NixOS _Unstable_. You will have to deal with breaking changes that we usually announce in release notes every once in a while. Of course that'll hit you faster on NixOS Unstable.

I do get to, I did, and I think the whole community should do more of that.

But speaking of that: I do see a release note update, but where are the upgrade instructions in that?

> > How about we introduce the multi-instance options as maybe services.fcgiwraps. and deprecate services.fcgiwrap, forwarding it to services.fcgiwraps.default?
> 
> I think that is undesirable.

How so?
