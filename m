From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sdl2-compat: init at 2.30.51
Date: Thu, 23 Jan 2025 08:16:22 +0000
Message-ID: <375938.c2609126089@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938#issuecomment-2609126089
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with writing package tests, but I can certainly give it a try. Do you have any ideas which SDL2-using package would be ideal to use for this? VVVVVV which I tried with is proprietary so that's probably not a good choice.

Edit: Also something to keep in mind there is that the name used for its pkg-config file is different from plain SDL2 (it's called `sdl2_compat.pc`). Would it make sense to provide a symlink matching the original pkgconfig name to aid in replacing packages' use of SDL2 with sdl2-compat?
