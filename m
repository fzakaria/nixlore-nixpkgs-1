From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.31.3 -> 3.31.5
Date: Sat, 11 Jan 2025 11:08:47 +0000
Message-ID: <372891.c2585205523@nixpkgs.nixlore.dev>
In-Reply-To: <372891@nixpkgs.nixlore.dev>
References: <372891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372891#issuecomment-2585205523
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > this needs to target staging
> > 
> > 
> > I think it can target staging-next because it's minor update and changelog says no changes to documented features or interfaces.
> 
> that is not sufficient. it will cause too many rebuilds. the staging-next cycle is nearing the end and this will cause a darwin stdenv rebuild and thus require another week of building just due to this change.
> 
> unless there are special circumstances, if a change can go into master it can go into staging-next otherwise it needs to target staging.

okay, I'll change targeted branch to staging.
