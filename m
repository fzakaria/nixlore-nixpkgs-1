From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Sun, 26 Nov 2023 23:00:49 +0000
Message-ID: <267244.c1826929897@nixpkgs.nixlore.dev>
In-Reply-To: <267244@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#issuecomment-1826929897
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 267244` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- doge
- doge.dist

- [X] package name fits guidelines
- [ ] package version fits guidelines
	- I've never seen a version like so: `${version}+prN` --- `rg --
	'version.*=.*\\+pr' pkgs/*` returns nothing.

	The [`vlc`][vlc] package, for example, fetches a patch, but does not mention
	it on its version.
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

[vlc]: <https://github.com/NixOS/nixpkgs/blob/1a0ebc9b6a392c30b2b0fbb007540bf556587382/pkgs/applications/video/vlc/default.nix#L216>
