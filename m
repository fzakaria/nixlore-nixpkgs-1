From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.1 -> 4.1.2
Date: Wed, 06 Mar 2024 23:07:13 +0000
Message-ID: <293787.c1982007667@nixpkgs.nixlore.dev>
In-Reply-To: <293787@nixpkgs.nixlore.dev>
References: <293787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293787#issuecomment-1982007667
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Can we mark it as broken for that arch?
> > 
> > 
> > The breakage seems to be caused by `vmTools`, which is only used to build images for `passthru.tests`.
> > The breakage of a `passthru.tests` test case doesn't sound sufficient to mark a package as broken.
> 
> Is there an open issue for that?

I haven't found any.

My current understanding toward the breakage only comes from the piece of build log pasted by @GaetanLepage. I'll need to test it on NixOnDroid and/or Raspberry Pi to see what is actually broken. (virtualization-related build failure on NixOnDroid could also be caused by PRoot, and RPi seems to be the best bet.)
