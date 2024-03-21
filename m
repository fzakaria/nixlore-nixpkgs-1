From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc98x: use ghc964 to bootstrap on Darwin
Date: Thu, 21 Mar 2024 18:46:29 +0000
Message-ID: <297616.c2013295665@nixpkgs.nixlore.dev>
In-Reply-To: <297616@nixpkgs.nixlore.dev>
References: <297616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297616#issuecomment-2013295665
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of https://github.com/NixOS/nixpkgs/pull/296909 or https://github.com/NixOS/nixpkgs/pull/297418

Damn, how do I so consistently manage to miss such duplicates?

Frankly I don't think it matters much if we bootstrap 9.8.x with a binary or Nix-built 9.6.x (maybe it matters for Hydra though?).
