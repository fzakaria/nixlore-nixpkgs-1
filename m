From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: numen
Date: Sun, 11 May 2025 21:45:22 +0000
Message-ID: <406225.c2870218950@nixpkgs.nixlore.dev>
In-Reply-To: <406225@nixpkgs.nixlore.dev>
References: <406225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406225#issuecomment-2870218950
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake packages vosk (and the english model for it) from [a very old, x86_64-linux only binary release](https://github.com/anpandey/numen-nix/blob/master/flake.nix#L20-L37). I think they meant that instead it should be done from source. I think that stale PR is a great starting point, as it already has a pretty well fleshed-out NixOS module, which can be built upon for numen.
