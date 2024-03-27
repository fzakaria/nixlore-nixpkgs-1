From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Wed, 27 Mar 2024 23:17:36 +0000
Message-ID: <261805.c2024138267@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-2024138267
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > any plans to merge this?
> > > > 
> > > > 
> > > > It's currently broken and I'm not sure how to fix the segfault, so at the moment, no.
> > > 
> > > 
> > > Is it specificallly 122.0.2 that segfaults, or do all versions do that?
> > 
> > 
> > Every version since v116 has been segfaulting. It's because he split the distribution into multiple binaries for multiple CPU featuresets, and now all of them segfault on NixOS.
> > I've tried v123, and it has the same issue.
> 
> Then it could be an upstream issue. I don't think that's normal.

Maybe? I'm going to open an issue upstream, but the binaries work on other distros. Even if we can't resolve it, maybe he can add a "normal" binary to the releases so we can use it.
