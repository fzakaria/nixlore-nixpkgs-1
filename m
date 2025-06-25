From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: Fix wayland support
Date: Wed, 25 Jun 2025 23:03:53 +0000
Message-ID: <419973.c3006482013@nixpkgs.nixlore.dev>
In-Reply-To: <419973@nixpkgs.nixlore.dev>
References: <419973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006482013
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After messing around with `nixpkgs-review` i am even more confused.
`nixpkgs-review pr 419973`: Fails
`nixpkgs-review rev HEAD`: Fails
`nixpkgs-review rev HEAD`: Forcing `python3Packages` fails
`nixpkgs-review rev HEAD`: Forcing `python312Packages` works

I have no clue what is going on, but i think this is a problem with the tooling (nixpkgs-review) not dealing with the if statement correctly since `nix build .#renderdoc` and the PR's CI works
