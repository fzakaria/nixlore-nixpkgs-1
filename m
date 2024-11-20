From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Wed, 20 Nov 2024 23:49:32 +0000
Message-ID: <357681.c2489773818@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2489773818
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`orElse` collides with the rust convention of `fn or_else(&self: &C<T>, other: impl Fn() -> T) -> C<T>`. The rust name for the null coalescing function is `or`, which is already taken in nixpkgs. `unless` is slightly shorter an option in the same vein as `otherwise`, with behavior kinda similar to the lisp macro `unless`.
