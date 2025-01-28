From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gi-ayatana-appindicator3: add dependency on libayatana-appindicator
Date: Tue, 28 Jan 2025 08:38:39 +0000
Message-ID: <377408.c2618281257@nixpkgs.nixlore.dev>
In-Reply-To: <377408@nixpkgs.nixlore.dev>
References: <377408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377408#issuecomment-2618281257
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sterni means this file: https://github.com/NixOS/cabal2nix/blob/master/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs

Add the mapping, we bump cabal2nix, then the change you are outlining happens automagically in hackage-packages.nix
