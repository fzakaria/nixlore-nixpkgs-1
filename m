From: "AlekSi" <AlekSi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 1.22.0 -> 1.23.1
Date: Thu, 08 Aug 2024 18:30:42 +0000
Message-ID: <329898.c2276423464@nixpkgs.nixlore.dev>
In-Reply-To: <329898@nixpkgs.nixlore.dev>
References: <329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329898#issuecomment-2276423464
X-GitHub-Login: AlekSi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That assertion checks that the compile-time source code path that should be absolute is indeed absolute. Something in the way that package is built breaks that invariant.

We will take a look.
