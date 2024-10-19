From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 19 Oct 2024 14:19:32 +0000
Message-ID: <347222.c2423909603@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2423909603
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I will look into supporting darwin a little bit later on, but I can't guarantee that I will maintain it.
> > 
> > 
> > Even the regular Firefox (in nixpkgs) doesn't support any -darwin platforms so I'm not sure if it's possible for Zen to. Can anyone knowledgeable about our Firefox build infrastructure confirm?
> 
> CC @mweinelt

Nobody maintained the darwin part of firefox and since it was broken for a long time it was removed.

That being said, I'm not a fan of community-based browser forks, since this is a security-critical application.
