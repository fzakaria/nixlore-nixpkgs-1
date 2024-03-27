From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 27 Mar 2024 14:54:51 +0000
Message-ID: <296284.c2022980941@nixpkgs.nixlore.dev>
In-Reply-To: <296284@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#issuecomment-2022980941
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > the libunwind change in libcxx looks like it got reverted on the last update.
> > 
> > 
> > It looks to be present still. It was only needed for git.
> 
> it should be in both. 18 is reverting two commits to make libunwind work the old way.

Alright, done.
