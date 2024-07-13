From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Sat, 13 Jul 2024 00:47:09 +0000
Message-ID: <324417.c2226590692@nixpkgs.nixlore.dev>
In-Reply-To: <324417@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#issuecomment-2226590692
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Attracting CVEs where? Affecting Nix's build infrastructure?

Theey meant that it would imply we are providing outdated and potentially insecure software, not that insecure software is being used to maintain Nixpkgs infra.

> 
> If you could point me to alternatives that provide similar functionality, I'd be very grateful. :) To me, the software is just "done". (And it's not hugely complex.) Therefore, it doesn't need to be updated regularly.

I tend to agree.

> 
> > EDIT: and this does not compile on `aarch64-darwin` so I don't know the point for setting `unix` in `meta.platforms`.
> 
> @AndersonTorres, could you please clarify this? :)

Theey meant to say theey tried to build it on Darwin and it failed.

Then, please add `broken = stdenv.isDarwin;` to meta set.
