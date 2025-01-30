From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest: fix build and tests on ghc 9.12
Date: Thu, 30 Jan 2025 12:33:54 +0000
Message-ID: <377911.c2624386563@nixpkgs.nixlore.dev>
In-Reply-To: <377911@nixpkgs.nixlore.dev>
References: <377911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377911#issuecomment-2624386563
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try `includes = [ "doctest.cabal" "test/Language/Haskell/GhciWrapperSpec.hs" ];` but it still failed. Maybe it was the line endings? Don't recall, half the things I tried patching fail for one reason or another
