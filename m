From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine can't load OpenGL if its called from /nix/store
Date: Sun, 05 Nov 2023 05:22:03 +0000
Message-ID: <265560.c1793641059@nixpkgs.nixlore.dev>
In-Reply-To: <265560@nixpkgs.nixlore.dev>
References: <265560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265560#issuecomment-1793641059
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that I'm using a stable channel to build this package. How can I use nixpkgs from my flake inputs?

Looks like `{ nix.registry.nixpkgs.flake = inputs.nixpkgs; }` doesn't work for me.
