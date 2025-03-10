From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: downgrade to the last working version
Date: Mon, 10 Mar 2025 18:38:08 +0000
Message-ID: <388594.c2711496557@nixpkgs.nixlore.dev>
In-Reply-To: <388594@nixpkgs.nixlore.dev>
References: <388594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388594#issuecomment-2711496557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was unable to find any guidance on how downgrading is handled on Nixpkgs, or if it is even allowed, so I have created this PR as a draft. Please notify me of any changes I need to make.
> 
> Downgrades are definitely allowed in nixpkgs, but they generally either is a pure revert of the commit introducing the change or use the same commit message style as the PR bumping the version, so in this case:
> 
> ```
> linuxKernel.kernels.linux_lqx: 6.13.5-lqx1 -> 6.12.16-lqx1
> ```
> 
> But in this particular case, considering that upstream just made a patch in the main branch I would wait until they cut a new release. I expect that this will not take long.

Got it. I will update this PR once a new release is made.
