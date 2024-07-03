From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-instafix: add quodlibetor as maintainer
Date: Wed, 03 Jul 2024 22:14:02 +0000
Message-ID: <324405.c2207396229@nixpkgs.nixlore.dev>
In-Reply-To: <324405@nixpkgs.nixlore.dev>
References: <324405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324405#issuecomment-2207396229
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add yourself to this file:

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

It should be a different/discrete commit. And it should come first. Follow this order and commit titles:

> maintainers: add quodlibetor

> git-instafix: add quodlibetor as maintainer

The order is necessary because second commit depends on first. Or else, eval fails!

Thanks for helping in upkeep.
