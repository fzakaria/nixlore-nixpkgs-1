From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Thu, 19 Jun 2025 08:18:54 +0000
Message-ID: <417630.c2987173304@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2987173304
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh nice. If it the patch can, you could apply that PR
> 
> This PR is not from source so not needed yet.
> 
> > Ah, you were already working on this?
> 
> Yes, I have a derivation on my PC. I'll post it tomorrow.
> 
> > Would you rather wait for your PR to be merged in and then be able to build from source instead?
> 
> I think it's fine to merge this before they include my patch (they might not even accept it). We'd have to wait for it to end up into a release too. Or if you want we could package it from source in one fell swoop right in this PR, but that is ultimately up to you. Nobody said that packaging from source is _required_, just _preferred_. If we do this we'd indeed have to `fetchpatch2` my PR in the meantime as @RossSmyth said.

I would also prefer to go ahead with this right now and only later see we could do it from source.
