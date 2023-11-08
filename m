From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: constrain to non-hosted environments
Date: Wed, 08 Nov 2023 23:14:18 +0000
Message-ID: <266268.c1802873499@nixpkgs.nixlore.dev>
In-Reply-To: <266268@nixpkgs.nixlore.dev>
References: <266268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266268#issuecomment-1802873499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> failed as: https://hydra.nixos.org/log/nv0q296sc06achvd7ljlrsn8x3qh8fg1-newlib-4.3.0.20230120.drv

I can't view this right now because

> Looks like Hydra is having some problems. Sorry about that!

but if it's

> an assertion was added when $out is an empty directory

can't we just remove the assertion?

Marking `newlib` as broken for almost-every platform seems like quite a sledgehammer.

When hydra is back online I'll fix whatever platforms it's broken on.
