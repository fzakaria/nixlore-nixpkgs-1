From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Mon, 23 Dec 2024 10:02:23 +0000
Message-ID: <367347.c2559346629@nixpkgs.nixlore.dev>
In-Reply-To: <367347@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#issuecomment-2559346629
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Line re-introduced :-)

> Looks good so far, ofborg will take very long time to finish, but your change looks good. If you tested it locally and it all still works (which is the case usually for simple patch updates) you can ping the maintainer to check it too. Due to the fact that morgen hasn't been moved to the new structure (pkgs/by-name) yet, he (at least as a simple package maintainer) won't be able to merge it though (He may have merge rights for the whole repo, I didn't check). With the new structure package maintainers can merge their packages themself using a bot.

Thanks for the information. I'm learning a lot! But if that's the case, shouldn't I just move the whole thing to `pkgs/by-name/mo/morgen`?
