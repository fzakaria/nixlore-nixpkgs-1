From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 31 Mar 2024 20:04:17 +0000
Message-ID: <300512.c2028891422@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2028891422
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fails for me in a fresh `docker.io/nixos/nix:latest` container with `nix --extra-experimental-features nix-command --extra-experimental-features flakes build github:NixOS/nixpkgs/nixos-unstable#libarchive --rebuild` (not quite sure how to do this in a non-flake-y way)

For reference, I'm building on an Intel i7-8705G.
