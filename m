From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix `regenerate-hackage-packages.sh`, and `Cabal_3_12_1_0`
Date: Tue, 16 Jul 2024 05:38:39 +0000
Message-ID: <327556.c2230065573@nixpkgs.nixlore.dev>
In-Reply-To: <327556@nixpkgs.nixlore.dev>
References: <327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327556#issuecomment-2230065573
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guessing, this might be fixed by removing 
https://github.com/NixOS/nixpkgs/blob/af5b395b5ca41c51269ec3b6a1d5f53374c2fa02/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml#L789

Then `crypton-connection_0_4_1` will be replaced with `crypton_connection`.
