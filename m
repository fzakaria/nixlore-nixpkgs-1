From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 19:49:12 +0000
Message-ID: <317861.r2105263794@nixpkgs.nixlore.dev>
In-Reply-To: <317861@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#pullrequestreview-2105263794
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like you uncritically deleted the text

> This zig_default_flags below is meant to avoid CPU feature impurity in
> Nixpkgs. However, this flagset is "unstable": it is specifically meant to
> be controlled by the upstream development team - being up to that team
> exposing or not that flags to the outside (especially the package manager
> teams).

without stopping to think about the implications of what you are doing and what that means for this package.

Frankly, this is sloppy work. I think this pull request should be reviewed carefully before being merged.
