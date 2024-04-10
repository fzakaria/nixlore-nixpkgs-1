From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy: fix binaries wrappers
Date: Wed, 10 Apr 2024 02:54:46 +0000
Message-ID: <302929.c2046448855@nixpkgs.nixlore.dev>
In-Reply-To: <302929@nixpkgs.nixlore.dev>
References: <302929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302929#issuecomment-2046448855
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

I'll just mention though that I don't see the benefit of the `etl` and `etlded` symlinks that have been around for a while; I think for people who don't launch the game via a GUI/menu system, having to launch `etl.i386` or `etl.x86_64` is not a big deal.

If multiple architectures are installed, it's non-deterministic as to which symlink becomes active in the system path.

Having said that, I don't expect a lot of people install both x86 arches.
