From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 13:29:41 +0000
Message-ID: <325909.c2220516513@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2220516513
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is currently limited in scope to the _6 packages that were failing. Did we want to include the change to _5 or break them up?
> 
> Up to you.

I'll break it up to let this unblock the currently broken packages that are affecting people, I dont know how many are using _5 atm.

EDIT: looks like 3 dependencies of the _5 version only so I'll spin up another PR for that one.
