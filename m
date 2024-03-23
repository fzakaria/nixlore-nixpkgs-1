From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Sat, 23 Mar 2024 03:25:53 +0000
Message-ID: <293838.c2016327336@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2016327336
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remember, you also opened a feature request on the https://github.com/NixOS/nixos-search/issues/741. And parsing a field that can raise an error is a pain in the butt, even when using a memory-paranoid language like Rust.

but they already have infrastructure for handling that, as other meta attributes are frequently unset.

and remember, indexing an unset field is only an error if it there is no default value

if anything, being inconsistent would probably require more code paths.

> Initially this was the only acceptable stance, since the src.meta.homepage is a bad heuristic.

why is it a bad herustic?

> This is a huge save. A huge and reliable save.

so, using `src.meta.homepage` is bad, but if we add a new field that does the exact same thing, that's reliable?
