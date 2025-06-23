From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 15:53:33 +0000
Message-ID: <419302.rc2161956836@nixpkgs.nixlore.dev>
In-Reply-To: <419302.patch.dd23e181c8bf@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev> <419302.patch.dd23e181c8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#discussion_r2161956836
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
> @@ -1,53 +0,0 @@
> [...]
> -
> -      # Needed for elm-format
> -      avh4-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/avh4-lib.nix { }));
> -      elm-format-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/elm-format-lib.nix { }));
> -      elm-format-test-lib = fixHaddock (self.callPackage ./elm-format/elm-format-test-lib.nix { });
> -      elm-format-markdown = fixHaddock (self.callPackage ./elm-format/elm-format-markdown.nix { });
> -    };
> -}

:tada:
