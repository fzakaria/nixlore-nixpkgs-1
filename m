From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 12 Mar 2025 19:56:04 +0000
Message-ID: <384099.c2718952641@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2718952641
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe nixForLinking is just temporary until everything uses the split package, and then we can get rid of it.

This is fine by me, that seems like the nicest path to it becoming obsolete, though you have to make sure that the libs there aren't referenced through pkgs.nix lest you have the exact same problem of the nixos/nix overlay being broken :)

So the libs from pkgs.nix have to have a different attr path than pkgs.nix in the future.
