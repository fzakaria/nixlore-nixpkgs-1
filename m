From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 08:25:01 +0000
Message-ID: <335989.c2298270723@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2298270723
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Secondly, if this is not on hackage we should put this in the pkgs/by-name hierarchy.

An example of how this can be done is actually `pkgs/by-name/ni/nixfmt-rfc-style`.

1. Create folder `pkgs/by-name/oa/oama`
2. Create `generated-package.nix` with cabal2nix.
3. Write a package.nix which calls haskellPackages.callPackage on ./generate-package.nix (It’s a bit more intricate in the linked example. Pick only what you need.)
4. update.sh is optional.
