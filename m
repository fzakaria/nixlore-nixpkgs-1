From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add script to sweep for unused overrides
Date: Wed, 16 Apr 2025 20:08:37 +0000
Message-ID: <384591.c2810646565@nixpkgs.nixlore.dev>
In-Reply-To: <384591@nixpkgs.nixlore.dev>
References: <384591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384591#issuecomment-2810646565
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Why do you use overrideAttrs for doCheck and patches? We normally also control these via overrideCabal within nixpkgs.

I had overrideCabal at start then noticed that `doCheck` and `patches` being arguments to mkDerivation meant the mechanism could also be used for derivations that aren't cabal packages
