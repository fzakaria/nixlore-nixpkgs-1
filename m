From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nyxt
Date: Tue, 23 Jan 2024 03:37:49 +0000
Message-ID: <282994.c1905237433@nixpkgs.nixlore.dev>
In-Reply-To: <282994@nixpkgs.nixlore.dev>
References: <282994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282994#issuecomment-1905237433
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `nix build --rebuild '.#sbclPackages.nyxt' ` on master (`0e0b16295676114d2994db7f620b52d7958dc33c`). There is no such error.  And the output hash is different from yours. Mine is `/nix/store/b27awqhcydvlhq807dsm6sjcn69m50f8-sbcl-nyxt-3.11.0.drv`.

I find that you are using zen kernel, is it a relative issue for that? Or do you override some packages?
