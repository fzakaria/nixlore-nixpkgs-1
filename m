From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes on start-up when wacom tablet is plugged
Date: Fri, 20 Dec 2024 16:41:16 +0000
Message-ID: <365168.c2557360730@nixpkgs.nixlore.dev>
In-Reply-To: <365168@nixpkgs.nixlore.dev>
References: <365168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365168#issuecomment-2557360730
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Luflosi,

> > Well...I'm relatively new to NixOS, I mean I don't know if Inkscape-1.4 is finally going to make its way into 24.11 or will it debut later into 25.05 (how can this be known?).
 
> Every six months a new stable branch (the next one is 25.05) is forked off of the unstable branch. So if we don't backport the Inkscape-1.4 update to 24.11, it will never be in 24.11, only in 25.05.

Yep I know but somehow packages like `firefox` get  updated in _stable_ whenever a new release of it appears, that's why I don't know if this happens with other packages. 

Is there a place in the docs that explains this behaviour?

> 
> I made a PR to backport the update to 24.11: #366809. But it may not qualify for backporting.

Ok, thanks!
