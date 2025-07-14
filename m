From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 14 Jul 2025 09:27:24 +0000
Message-ID: <424162.c3068611647@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3068611647
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It usually takes some time for each library to release a new version after agda's package bump, so I feel merging agda library bumps into `haskell-updates` would delay things more than desired.

Just for clarity, the breaking packages are things which use `agda` as an executable, not as a haskell library, and the breakages are due to (intentional) changes in the executable rather than just haskell version bumping.
