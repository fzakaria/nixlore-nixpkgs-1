From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 22:35:44 +0000
Message-ID: <363390.c2547002723@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2547002723
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeded for me with `nixos-unstable` 3566ab724667, I just checked it again. Can you maybe try on that branch. Alternatively I can open a PR if that makes things easier.

I built with `NIXPKGS_ALLOW_UNFREE=1 nix build --impure ~/nixpkgs\#xpraWithNvenc` if that changes anything.
