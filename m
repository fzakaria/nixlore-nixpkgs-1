From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.25.0 -> 1.28.0
Date: Thu, 05 Sep 2024 17:19:34 +0000
Message-ID: <339769.c2332260220@nixpkgs.nixlore.dev>
In-Reply-To: <339769@nixpkgs.nixlore.dev>
References: <339769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339769#issuecomment-2332260220
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce the rollup issue in a fresh docker container, but the package built. On my host machine I'm running a few days older nixos-unstable, but the nix version seems to be older than it should be: 2.18.5. Possibly related: https://github.com/NixOS/nix/issues/10680.
I removed the rollup patch, if ofborg can build it I'm happy, but still curious why did it happen.

@ofborg build bruno
