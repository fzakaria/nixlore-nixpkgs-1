From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: fix build
Date: Wed, 08 Nov 2023 09:37:29 +0000
Message-ID: <266224.c1801421444@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224#issuecomment-1801421444
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > never saw that failure -- just fixed the one listed in the hydra log, which was reproducible on my machine (x64 linux) https://hydra.nixos.org/log/zbm3v2yyvdkzl9gyaqdb6hcggzwsh6a7-teller-1.5.6.drv
> > > 
> > > 
> > > my is also x86_64-linux, let me try using your commit instead of a merge
> > 
> > 
> > @robert-manchester you commit indeed builds ,but merge fails ( i tried two times with same error )
> > rebase on master, you should get same error
> 
> the PR is only 50 commits off master. i did pull master in and rebase and still can not reproduce the error you have above. can only reproduce the error from hydra without my change.

can you try running `nixpkgs-review pr 266224` ?
