From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Wed, 04 Jun 2025 08:27:24 +0000
Message-ID: <413822.c2939101920@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2939101920
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the propagation change done in the commit mentioned above

https://github.com/NixOS/nixpkgs/blob/5f1a4a4d336c01091d2a793819fc50d252578d06/pkgs/development/libraries/c-blosc/1.nix#L36

can successfully build otb package, so maybe bringing too many dependencies?
