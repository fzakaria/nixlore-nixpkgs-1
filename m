From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcgiwrap: add option migration instruction errors
Date: Thu, 11 Jul 2024 12:18:22 +0000
Message-ID: <324923.c2222785569@nixpkgs.nixlore.dev>
In-Reply-To: <324923@nixpkgs.nixlore.dev>
References: <324923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324923#issuecomment-2222785569
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An alternative would be of course to just forbid instance names that conflict with an old option for a while (i.e. one release cycle). Don't think people absolutely _need_ to call their instance `enable`.

That's not an alternative, because it still blocks top-level options from being introduced.
