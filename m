From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Sun, 24 Nov 2024 16:50:27 +0000
Message-ID: <357949.c2496104486@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2496104486
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can attempt to build `nix-everything-static` in NixOS/nix

EDIT:
That attempts to build the perl bindings and perl static is broken in their nixpkgs revision  so comment everything `nix-perl-bindings` in `./packaging/everything.nix`

Perl cross-compiles on master(and 24.11 probably) so the bindings should be fixed after https://github.com/NixOS/nix/pull/11566
