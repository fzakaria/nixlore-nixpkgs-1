From: "choreutes" <choreutes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Tue, 28 Jan 2025 08:50:20 +0000
Message-ID: <354823.c2618322558@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2618322558
X-GitHub-Login: choreutes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `whoosh` is more like an optional dependencies. https://github.com/papis/papis/blob/d396c7445dd23c5e452400efe80b37cb0baa5068/doc/source/database_structure.rst#the-database

Yes, whoosh is mentioned in the [pyproject file](https://github.com/papis/papis/blob/d396c7445dd23c5e452400efe80b37cb0baa5068/pyproject.toml#L120) as an optional dependency. It doesn't sound like an optional feature in the documentation, though, at least to me. That's why I was confused.

> I see no issue with adding it back. Can you make a PR @octvs or @choreutes ?

Maybe I can have a look at it on the weekend or so. Now that I'm looking at the optional dependencies I also see the jinja2 formatter there which offers some cool features. Maybe optional deps would be nice here, too, in case people really want to override?
