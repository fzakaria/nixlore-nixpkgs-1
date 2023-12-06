From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Wed, 06 Dec 2023 19:43:58 +0000
Message-ID: <271508.c1843579249@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1843579249
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this issue should stay open because it is not necessary to edit the coreutils packaged in nix. One can just make another package that only includes advcpmv commands like arch does: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=advcpmv

The problem is that advcpmv is a patch that modifies only cp and mv, while coreutils has a truckload of extra commands.
It can cause conflicts with existing packages.
