From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 09:09:19 +0000
Message-ID: <363068.c5326060497@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5326060497
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, before people from this thread go around yelling at random KDE developers: there are two bugs here, the `colors` thing and the general slowness-due-to-a-lot-of-path-chasing. The former is probably a bug somewhere that needs investigating, because I can't reproduce it here. The latter is much more complicated:

- it is (largely) a Qt bug, not a KDE one
- it is a big architectural problem that is not trivial to address and probably requires layers of caching in a lot of places
- it is generally not an issue on fast enough storage or non-NixOS systems

So please don't go around yelling at KDE developers/maintainers to FIX IT NAOW, it's complicated, it's a known issue, there is no quick and easy solution, if you want to help, go write some code.
