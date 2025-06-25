From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: Fix wayland support
Date: Wed, 25 Jun 2025 20:48:44 +0000
Message-ID: <419973.c3006104153@nixpkgs.nixlore.dev>
In-Reply-To: <419973@nixpkgs.nixlore.dev>
References: <419973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006104153
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird i didnt touch anything that would cause this...
I can build it on my machine with `nix build .#renderdoc` and the PR CI passed... 
running `nixpkgs-review pr 419973` myself i get the same error.

I tried rebasing to see if this was an issue with something else getting merged but `nix build` works and `nixpkgs-review` still fails.
I have no clue what would cause `nix build` to build successfully but cause `nixpkgs-review` to fail
