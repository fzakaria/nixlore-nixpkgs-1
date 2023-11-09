From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: fix build & misc cleanups
Date: Thu, 09 Nov 2023 09:14:31 +0000
Message-ID: <263916.c1803444282@nixpkgs.nixlore.dev>
In-Reply-To: <263916@nixpkgs.nixlore.dev>
References: <263916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263916#issuecomment-1803444282
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>     1. Package version
>        As of [4e4bbb01](https://github.com/NixOS/nixpkgs/blame/4e4bbb01ebfa4a1ce322f036007ec4d653071523/pkgs/README.md#L313), there's a new [naming convention for
>        packages](https://github.com/NixOS/nixpkgs/blob/4e4bbb01ebfa4a1ce322f036007ec4d653071523/pkgs/README.md#package-naming):
>        > If a package is a commit from a repository without a version assigned,
>        > then the `version` attribute should be the latest upstream version preceding
>        > that commit, followed by -`unstable`- and the date of the (fetched) commit.
>        > The date must be in "`YYYY-MM-DD`" format.

Huh, I was not aware of this change. Fixed.
