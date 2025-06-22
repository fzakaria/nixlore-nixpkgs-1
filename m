From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 23:22:10 +0000
Message-ID: <419090.c2994519638@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994519638
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages from, say mkDerivation don't need any additional configuration to support cross-compilation, right?

Such packages do not constitute a meaningful category.

Whatever is done on the Nix side, it is almost always in order to run the upstream build system and to feed it the dependencies. _If_ upstream uses a popular build system and has cross-compilation working anywhere at all, the chances are pretty good. If upstream has a build system with no idea about cross-compilation, Nix does not have enough information to make it work.

> And then Apple's M1 came out.

Not the best example: just doing native builds there is not a completely absurd idea.
