From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc96.singletons-base: unbreak
Date: Mon, 08 Jul 2024 11:45:12 +0000
Message-ID: <325322.c2213791308@nixpkgs.nixlore.dev>
In-Reply-To: <325322@nixpkgs.nixlore.dev>
References: <325322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325322#issuecomment-2213791308
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

singletons-base relies on GHC internals. So often times the versions are broken for different reasons. E.g. the version that is compatible with ghc9.6 has issues with the test suite. The version with ghc9.8 has a working test suite but had other issues (addressed in the previous pr)
