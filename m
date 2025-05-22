From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 23:33:37 +0000
Message-ID: <395991.c2902853695@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2902853695
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd be keen to hear where others think the best place for the release note is, and how in-depth it ought to be.
> 
> sysinit.vim isn't very widely used (if it were, there would probably be support for sysinit.lua by now). I think it's highly unlikely to affect anyone on NixOS, but I don't know if that assumption holds for other distros. Perhaps a short note about the change is a good idea, but I wouldn't bother providing a way to restore the old behaviour unless lots of people ask for it.

I am in agreement with this statement.

I added a release note which I believe to be adequate.

There is some info in the neovim docs already that one can use passthru.initRc to do such restorations of old behavior already, I don't feel it is particularly necessary to call it out specifically in the release notes here for something like that, and would just be a distraction.
