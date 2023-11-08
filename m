From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: fix build & misc cleanups
Date: Wed, 08 Nov 2023 23:48:32 +0000
Message-ID: <263916.r1721459809@nixpkgs.nixlore.dev>
In-Reply-To: <263916@nixpkgs.nixlore.dev>
References: <263916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263916#pullrequestreview-1721459809
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

# Reviewed points

Result of `nixpkgs-review pr 263916` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- openrussian-cli

- [X] package name fits guidelines
- [ ] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build

# Possible Improvements

1. Package version
	As of [4e4bbb01][4e4bbb01], there's a new [naming convention for
packages][convention]:
	> If a package is a commit from a repository without a version assigned,
	> then the `version` attribute should be the latest upstream version preceding
	> that commit, followed by -`unstable`- and the date of the (fetched) commit.
	> The date must be in "`YYYY-MM-DD`" format.

[4e4bbb01]: <https://github.com/NixOS/nixpkgs/blame/4e4bbb01ebfa4a1ce322f036007ec4d653071523/pkgs/README.md#L313>
[convention]: <https://github.com/NixOS/nixpkgs/blob/4e4bbb01ebfa4a1ce322f036007ec4d653071523/pkgs/README.md#package-naming>
