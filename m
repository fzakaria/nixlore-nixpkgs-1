From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: TRX (run Tomb Raider 1/2 games)
Date: Fri, 16 Feb 2024 20:56:26 +0000
Message-ID: <289219.c1949324252@nixpkgs.nixlore.dev>
In-Reply-To: <289219@nixpkgs.nixlore.dev>
References: <289219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289219#issuecomment-1949324252
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to open the exact same request!

However, the game's build recipe is based on Docker which makes the build rather complicated on/with Nix (the inputs are mutable and impure - you never know what docker container you're going to end up with).

I don't know how to approach this in Nix - or whether there even is a way to expose Docker daemon to the build environment...
