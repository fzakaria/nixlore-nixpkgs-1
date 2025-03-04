From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 04 Mar 2025 17:56:27 +0000
Message-ID: <322970.c2698474031@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2698474031
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freelock I have had this workaround working for a while: https://github.com/gvolpe/nix-config/blob/15f59725e255df55ee30238c7dec93744377bcdd/home/overlays/zoom/default.nix#L10

It just stopped working after upgrading my flake inputs, which includes the `nixpkgs-24.05` release channel: https://github.com/gvolpe/nix-config/pull/288

I [reverted the update](https://github.com/gvolpe/nix-config/commit/15f59725e255df55ee30238c7dec93744377bcdd) of the `24.05` release channel, but still same issue remains.
