From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: valkey
Date: Sun, 31 Mar 2024 11:07:48 +0000
Message-ID: <299796.c2028647318@nixpkgs.nixlore.dev>
In-Reply-To: <299796@nixpkgs.nixlore.dev>
References: <299796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299796#issuecomment-2028647318
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Probably it makes sense to wait until the first release
> 
> I would prefer to switch the package name now, so I don't forget about it later. I wouldn't want to accidentally continue using redis.

The current "releases" in the repo that should be used are still redis with redis commands, instead of "initing" this package as unstable, I would prefer to just wait until they make the release with the naming change in my opinion.

Still, creating the valkey package is trivial since it is just a copy of the redis one.
