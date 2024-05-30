From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 14:45:14 +0000
Message-ID: <315857.c2139766171@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857#issuecomment-2139766171
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I currently don't see a good replacement for this command in the old cli interface.

There is a mishmash of `nix-store` commands to query individual fields of the path info JSON. Agreed that is much less nice to use! 

> If we make sure that we run this NixOS test on every nix version bump, than we can also fix it.

That's true. If we the tests make clear they are not locking down features users should rely on, but just sanity checking Nixpkgs' own internal usage of experimental stuff, it is less bad.
