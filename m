From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:05:53 +0000
Message-ID: <412535.c2925444080@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2925444080
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's only testing Mehta, how about making use of the CI eval script to get all the packages that would be evaled and ask for meta from all of them?
>
> `for pkg in $(< pkgs); do nix-instantiate --eval --strict --json -A $pkg.meta; done`
>
> On both the branch and master and diff them. Should be identical.

Hi,

Please note that this PR does not correct all uses of `with lib;` it only fixes packages that are affected by the use of `version`.
I have intentionally limited the scope of the apps listed above in the details.

Best Regards
