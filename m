From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Sat, 14 Jun 2025 06:02:13 +0000
Message-ID: <416356.c2972313798@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2972313798
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you find out whether a version included breaking changes? For example [e6d4a7a](https://github.com/NixOS/nixpkgs/commit/e6d4a7a0520736b2ef879aadc4e7cf24630bce40) - that did backport yazi with an upgrade of the minor version (`25.4.8 -> 25.5.28`). Most notably the changelog for `25.5.28` lists breaking changes, although this seems to be a patch release 👀 ?
> 
> On one hand we want patch releases to be backported, right? But if they break stuff in their patch releases, I feel uneasy about this.

Yazi does not follow semver, the version number only represents the release date. Breaking changes can be found in the release notes.
