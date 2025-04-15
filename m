From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.documentationTarball: switch to random
Date: Tue, 15 Apr 2025 21:20:00 +0000
Message-ID: <398647.c2807545170@nixpkgs.nixlore.dev>
In-Reply-To: <398647@nixpkgs.nixlore.dev>
References: <398647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398647#issuecomment-2807545170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This indicates a packaging problem for `vector`, so nothing we should worry about here.

We may also be dealing with the named, but public library component incorrectly. We probably should investigate that still and figure out if we need to change cabal2nix / mkDerivation.
