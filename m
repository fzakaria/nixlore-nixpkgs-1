From: "deviantsemicolon" <deviantsemicolon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Tue, 26 Mar 2024 18:53:36 +0000
Message-ID: <261805.c2021237634@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-2021237634
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > any plans to merge this?
> > > 
> > > 
> > > It's currently broken and I'm not sure how to fix the segfault, so at the moment, no.
> > 
> > 
> > Is it specificallly 122.0.2 that segfaults, or do all versions do that?
> 
> Every version since v116 has been segfaulting. It's because he split the distribution into multiple binaries for multiple CPU featuresets, and now all of them segfault on NixOS.
> 
> I've tried v123, and it has the same issue.

Then it could be an upstream issue. I don't think that's normal.
