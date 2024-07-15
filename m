From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Mon, 15 Jul 2024 08:08:28 +0000
Message-ID: <324417.c2227921827@nixpkgs.nixlore.dev>
In-Reply-To: <324417@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#issuecomment-2227921827
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > EDIT: and this does not compile on `aarch64-darwin` so I don't know the point for setting `unix` in `meta.platforms`.
> > 
> > 
> > @AndersonTorres, could you please clarify this? :)
> 
> Theey meant to say theey tried to build it on Darwin and it failed.

It only supports Linux and Solaris. Not sure whether we track Solaris support for packages somewhere.

> Then, please add `broken = stdenv.isDarwin;` to meta set.

Will do.
