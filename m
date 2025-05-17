From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 19:02:51 +0000
Message-ID: <400351.c2888540438@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888540438
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to take CI out of the equation here. Neither the old "variants" (that's what I call pkgsXXX stuff right now), nor my new proposal are made for CI. They are about entrypoints for CLI.

The problem is we need it to work with both.

> * Do the alias solution as proposed to stop those variants from being used inside nixpkgs.

I don't see how that could work since it doesn't qualify as an alias. Aliases are currently being used for aliases and things removed. Plus, we're going to be adding deprecated.nix.

> * Run CI for those things differently, via specifically crafted nixpkgs-calls.

What would this look like? It sounds just like `pkgs*`.

> * Explore the idea of a new, CLI-friendly, composable entrypoint for nixpkgs.

That sounds good.
