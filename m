From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 1.9.26
Date: Sat, 26 Oct 2024 18:07:56 +0000
Message-ID: <348780.c2439678949@nixpkgs.nixlore.dev>
In-Reply-To: <348780@nixpkgs.nixlore.dev>
References: <348780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348780#issuecomment-2439678949
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I meant 2.0.1, 2.0.0 had the same error.
> > 
> > Yeah, I'll clean up the branch and push it, probably tonight or tomorrow.
> 
> Any news @r-vdp ? (no pressure)

Yeah, I've got the unit tests to work, now it's just the VM test that remains. I think some things changed about install destinations and there's some config files that are not ending up in the right location anymore.

After that I'll need to do some cleanup, check whether all dependencies are still required, etc.

I'll make a draft PR when I'm back behind my laptop, in case you want to have a look already.
