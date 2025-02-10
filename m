From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: unbound.man
Date: Mon, 10 Feb 2025 10:42:29 +0000
Message-ID: <380854.c2647600481@nixpkgs.nixlore.dev>
In-Reply-To: <380854@nixpkgs.nixlore.dev>
References: <380854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380854#issuecomment-2647600481
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid I'm not motivated to be in `unbound.meta.maintainers` 

That's fair, and thanks for explicitly setting expectations! (I guess there's a wider story of maintainers being somewhat de-facto-responsible for any unmaintained dependencies, but that's way outside the scope of this issue ;) )

> or solve relatively minor issues in it.

This issue is definitely minor in that it only affects the manpages and is probably low-hanging fruit to fix - but I'd say it's major in terms of impact, as it's one of the few problems that currently cause our minimal ISO not to be independently reproducible.
