From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Thu, 08 Feb 2024 02:16:03 +0000
Message-ID: <286993.r1869153822@nixpkgs.nixlore.dev>
In-Reply-To: <286993@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#pullrequestreview-1869153822
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for taking on maintainership and keeping track of upstream changes! All those `gqlgen` dependencies always make me so nervous...

+1 for the intention of factoring common parts more rationally, all these versions and hashes scattered around make version bumps so very tedious.

I also tested compilation on an AArch64 box; results follow.

Result of `nixpkgs-review pr 286993` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  21 packages built:

- sourcehut.buildsrht
- sourcehut.buildsrht.dist
- sourcehut.coresrht
- sourcehut.coresrht.dist
- sourcehut.gitsrht
- sourcehut.gitsrht.dist
- sourcehut.hgsrht
- sourcehut.hgsrht.dist
- sourcehut.hubsrht
- sourcehut.hubsrht.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist
- sourcehut.mansrht
- sourcehut.mansrht.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist
- sourcehut.pagessrht
- sourcehut.pastesrht
- sourcehut.pastesrht.dist
- sourcehut.todosrht
- sourcehut.todosrht.dist

Reviewed-by: nessdoor <nessdoor@users.noreply.github.com>
