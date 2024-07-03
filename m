From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: Fix hash
Date: Wed, 03 Jul 2024 12:52:09 +0000
Message-ID: <324139.c2206007249@nixpkgs.nixlore.dev>
In-Reply-To: <324139@nixpkgs.nixlore.dev>
References: <324139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324139#issuecomment-2206007249
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked, new hash works fine. I asked via e-mail, here's some relevant bits for transparency:

> I wrote a message about this when it
> happened -- that a small patch was required for Windows to be able to
> export snap-highlight text reliably. You can find a forwarded copy of
> that message below.
> 
> […]
> 
> > (1) Is this intentional? If yes, is it possible to get proper stable 
> > version tarballs?
> 
> The circumstances vary, and sometimes (I think it's happened twice or
> three times in RCU's history) I've needed to patch the source of a
> development release immediately after posting.

There was the suggestion of using the git tag instead, but I don't think we'd want users to put a URL with a paywall-gated ID into the store…
