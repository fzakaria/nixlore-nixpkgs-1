From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Wed, 11 Dec 2024 12:08:59 +0000
Message-ID: <342763.c2535817027@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2535817027
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should be no need to "disable tearing", it should vsync properly out of the box, unless you're running an application that explicitly opts out of vsync like a game.

It doesn't. A patch to implement some basic vsync in the generic modesetting driver was only merged last year and it's still not in the latest release (21.1.14). Apparently the xorg devs wants us to suffer.
