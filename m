From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: this derivation has bad 'meta.outputsToInstall
Date: Fri, 27 Sep 2024 10:13:29 +0000
Message-ID: <344632.c2378934350@nixpkgs.nixlore.dev>
In-Reply-To: <344632@nixpkgs.nixlore.dev>
References: <344632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344632#issuecomment-2378934350
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* What does running `nix-instantiate --eval --strict -A cabal2nix.meta.outputsToInstall '<nixpkgs>'` yield?
* Find out what revision your nixpkgs channel is using, e.g. via `nix-instantiate --eval --strict '<nixpkgs>' -A lib.version`.
