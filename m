From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 00:03:38 +0000
Message-ID: <369283.c2734984132@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2734984132
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just updated the meta data of Typst packages. This is the annoying part as Typst Universe API doesn't provide a way to fetch a package with a specific hash, so once in a while (idk how frequent, maybe in a few days) all packages have a different hash (including ones with older versions). This is some features perhaps can be requested to the Typst Universe.
> 
> This is called "hash instability," which is an annoying behavior of some upstream sources, including GitHub tarballs.
> 
> How about using `fetchzip` instead of `fetchurl`? `fetchFromGitHub` also uses `fetchzip` to cope with such a situation.

How would `fetchzip` help with this situation in comparison to `fetchurl` tho? Seems that if the upstream updates their content with the same URL, there's nothing you do to fetch the old content. Unless this has sth to do with nixos binary cache.
