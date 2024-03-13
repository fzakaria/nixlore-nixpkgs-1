From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request for Haskell packages: `mark-unbroken.sh` script
Date: Wed, 13 Mar 2024 00:38:57 +0000
Message-ID: <293115.c1992851378@nixpkgs.nixlore.dev>
In-Reply-To: <293115@nixpkgs.nixlore.dev>
References: <293115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293115#issuecomment-1992851378
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * create a new temporary branch from `haskell-updates`
> 
> * delete all packages from `broken.yaml`; commit
> 
> * build all packages on Hydra, which identifies the broken ones

We already do this manually once in a while (maybe once every 6 months or so).

Like @eldritch-cookie said, in theory it would be possible to automate all of this (or at least a lot of it), but no one has yet put in the work to get a reasonable system in place to do this automatically all of the time.  I think we're all in agreement that it would be great to have something like this, as long as there is someone willing to implement it and keep it running.  

This is one of those projects that is straightforward in theory, but in practice there are a bunch of tradeoffs to consider and little things to figure out.
