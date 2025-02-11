From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.miso-examples: build with js backend
Date: Tue, 11 Feb 2025 02:21:44 +0000
Message-ID: <380737.c2649667478@nixpkgs.nixlore.dev>
In-Reply-To: <380737@nixpkgs.nixlore.dev>
References: <380737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380737#issuecomment-2649667478
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this builds with the 1.8.7 versions. 
Given `miso-examples` doesn't actually run yet with `pkgsCross.ghcjs` (some linking stuff ?) and it's not a library, I'm drafting until we next bump hackage.
