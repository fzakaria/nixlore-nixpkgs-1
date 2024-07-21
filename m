From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sun, 21 Jul 2024 19:29:48 +0000
Message-ID: <328247.c2241749614@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2241749614
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My first guess is that its not cuda 12.4
> 
> I didn't notice any version checks?
> 
> > update cuda
> 
> Will need to go in a separate pr

yeah ik, I was cherry picking it rn. The problem is actually it is trying to build it with cuda, but it is a build without cuda? I really need some help here. I have no plan what so ever what to do here
