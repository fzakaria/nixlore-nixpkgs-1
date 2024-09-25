From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich external libraries permission error
Date: Wed, 25 Sep 2024 10:59:14 +0000
Message-ID: <344354.c2373758566@nixpkgs.nixlore.dev>
In-Reply-To: <344354@nixpkgs.nixlore.dev>
References: <344354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344354#issuecomment-2373758566
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked a bit more on this now and realised that this is because syncthing is hardened to make its home directory private via systemd. Possibly there are also more restrictions. But this is nothing that immich can solve.
