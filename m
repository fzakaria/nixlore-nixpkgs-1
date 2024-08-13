From: "altsalt" <altsalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Tue, 13 Aug 2024 16:56:42 +0000
Message-ID: <324551.c2286705201@nixpkgs.nixlore.dev>
In-Reply-To: <324551@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#issuecomment-2286705201
X-GitHub-Login: altsalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still impacted by this and haven't yet bitten the bullet to update to the unstable version. That said, I figured I'd respond to a couple of the suggestions with concerns as this will likely not be the only package that faces this problematic pattern.

> I think the proper solution is just to pick certain packages from unstable, even if all your other packages are from 24.05. It works fine, NixOS is designed with this sort of thing in mind.

One of the problems with this solution is that you may forget to remove the unstable version and an update comes down the pipe which puts things out of sync again in a future stable release.

> For 24.05 we could backport it as a `joplin_3` package

This solution may have a similar problem. Migrating to a higher version needs to be taken into account by whoever is maintaining the future named-version packages.

---

p.s. Is there an accessible write-up on how packages get flagged for addition to stable and such? Figure that having a set of rules that can be pointed to, and then updated to handle these sorts of edge cases, would be an easy response in the future.
