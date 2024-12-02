From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Mon, 02 Dec 2024 17:13:19 +0000
Message-ID: <287852.c2512198077@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#issuecomment-2512198077
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most build helpers would respect user-specified phases. For example, this is how `buildGoModule` provides its `buildPhase`:
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L202
> 
> Are there solid reasons to prohibit users from specifying the `buildPhase` and the `installPhase`?

This is resolved.
