From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Tue, 12 Nov 2024 14:47:59 +0000
Message-ID: <355231.c2470735851@nixpkgs.nixlore.dev>
In-Reply-To: <355231@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#issuecomment-2470735851
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding compatibility, the rename of `bin/minetest` in particular is my biggest concern, but isn't the only breaking change: https://dev.minetest.net/Changelog#5.9.1_.E2.86.92_5.10.0

So personally I wouldn't backport it either, but I don't feel strongly about it if the other maintainers disagree.

edit: I didn't notice the `minetest -> luanti` symlinks! 

> I'm also interested in helping maintenance for luanti/minetest if you'll have me. If so should I add it as a separate commit? 🙂

Feel free to :)
