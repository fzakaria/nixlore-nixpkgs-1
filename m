From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Fix on macOS
Date: Fri, 13 Dec 2024 18:53:12 +0000
Message-ID: <364757.c2542057350@nixpkgs.nixlore.dev>
In-Reply-To: <364757@nixpkgs.nixlore.dev>
References: <364757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364757#issuecomment-2542057350
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 `cabal2nix` calls `nix-prefetch-git`, which clones a Git repository to `$TMP` and then calls `nix-hash` on it, which fails on macOS on _all Nix versions available in Nixpkgs._
