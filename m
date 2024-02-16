From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-tkg
Date: Fri, 16 Feb 2024 00:12:31 +0000
Message-ID: <287189.c1947540404@nixpkgs.nixlore.dev>
In-Reply-To: <287189@nixpkgs.nixlore.dev>
References: <287189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287189#issuecomment-1947540404
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am thinking in putting linux-tkg building all in one package so it can be ["nixOS compliant"](https://nixos.wiki/wiki/Linux_kernel), now I wonder should I add a "linux-tkg-configurer" also? What is the community opinion?

My personal opinion is :

Tkg provide a customization.cfg so I suppose its easy to configure using it as a base.

If it's all from source, the customization is essential, even if you want to use modprobed-db to optimize compilation time for your own system.

It has also the waydroid module in option and this can be useful too.

So for me, a linux-tkg-configurator is Yes.
