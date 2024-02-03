From: "willruggiano" <willruggiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.20.8 -> 0.20.9
Date: Sat, 03 Feb 2024 00:59:59 +0000
Message-ID: <284045.c1924974111@nixpkgs.nixlore.dev>
In-Reply-To: <284045@nixpkgs.nixlore.dev>
References: <284045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284045#issuecomment-1924974111
X-GitHub-Login: willruggiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason for not doing `cargoLock.lockFile = "${src}/Cargo.lock";`, rather than copying the entire Cargo.lock file into nixpkgs? Just curious because I typically do that in my personal flakes.
> 
> `${src}/Cargo.lock` will require `src` derivation to be built, which is not allowed in hydra to speed up evaluation
> 
> you can read more https://nixos.org/manual/nix/stable/language/import-from-derivation

Thanks for the pointer!
