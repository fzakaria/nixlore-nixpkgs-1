From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lmstudio: 0.2.22 -> 0.2.24
Date: Tue, 28 May 2024 18:10:25 +0000
Message-ID: <314992.c2135843601@nixpkgs.nixlore.dev>
In-Reply-To: <314992@nixpkgs.nixlore.dev>
References: <314992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314992#issuecomment-2135843601
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just skimmed through [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) again and it states:
> 
> > When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add . Add the commit **before those making changes to the package or module**. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
> 
> Therefore, you might want to change the order of the commits to have adding yourself into the maintainers list before doing the changes to the package.
> 
> Also from a practical standpoint it makes sense: The package would be broken in the commits between "adding yourself to the list of maintainers in the package" and "adding yourself into the maintainers-list.nix".

:100: -- I should've noticed this.
