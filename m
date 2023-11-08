From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: fix build
Date: Wed, 08 Nov 2023 09:26:15 +0000
Message-ID: <266224.c1801400734@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224#issuecomment-1801400734
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > never saw that failure -- just fixed the one listed in the hydra log, which was reproducible on my machine (x64 linux) https://hydra.nixos.org/log/zbm3v2yyvdkzl9gyaqdb6hcggzwsh6a7-teller-1.5.6.drv
> 
> my is also x86_64-linux, let me try using your commit instead of a merge

@robert-manchester you commit indeed builds ,but merge fails ( i tried two times with same error )

rebase on master, you should get same error
