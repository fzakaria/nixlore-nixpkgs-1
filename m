From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable enforcement of `pkgs/by-name` for new packages (by updating the pinned version)
Date: Fri, 19 Jan 2024 12:09:00 +0000
Message-ID: <281835.c1900301434@nixpkgs.nixlore.dev>
In-Reply-To: <281835@nixpkgs.nixlore.dev>
References: <281835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281835#issuecomment-1900301434
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

> I reverted the nodejs_16 removal in that branch because I still need it.

Not sure what you mean, those validation errors shouldn't occur if you removed nodejs. And I can't see anything relating to nodejs in that PR.

>  This just raises on concern: Do we now need to update the rev everytime a new compiler/interpreter version is released?

Also not entirely sure what you mean. The `rev` that gets updated in this PR is only used for the version of the nixpkgs-check-by-name tool. It only needs to be updated if the tooling changed in any significant way and we want to update CI to use those changes.
