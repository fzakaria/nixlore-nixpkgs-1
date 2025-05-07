From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Wed, 07 May 2025 12:01:24 +0000
Message-ID: <315557.c2858313567@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#issuecomment-2858313567
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not just services/redis and services/valkey?
> 
> Why do we need two services if they are 100% compatible right now and we effectively would need to do each change to both of them?

I already explained my whole point above:

>>If it is not desired to have it in different services, then in my opinion then the "default" should be the one to name the service, >>so I would prefer to rename redis to valkey and offer a deprecation warning on "redis" to avoid breaking existing configurations.

It could be from an alias to the same service to a deprecation, but that's my opinion obviously.
