From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Thu, 23 Apr 2026 12:22:47 +0000
Message-ID: <269788.c4304308656@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-4304308656
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught a few more stragglers: #512729, #512727, and #512689. After those, only https://github.com/NixOS/cabal2nix/pull/677 is left to fix the Haskell package set; I would hope for some reviews on those.
