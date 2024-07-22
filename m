From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 22 Jul 2024 18:57:58 +0000
Message-ID: <264126.c2243617447@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2243617447
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I feel more comfortable with this approach is because I 
am currently working with the Giac maintainer on upstreaming both 
patches; these can safely be dropped whenever Giac gets updated 
next, so I don't think there's a maintenance burden.

On Mon, Jul 22, 2024 at 13:39:22 EST Guillaume Girol wrote:

> You wrote large (but simple) patches to fix the build of giac 
> with
> C++17. I think it would be both simpler and more maintainable to 
> tell
> the compiler to use an older c++ standard instead, and minimize
> patching. See https://github.com/NixOS/nixpkgs/pull/309356 for 
> an
> example.
