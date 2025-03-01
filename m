From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nix-heuristic-gc
Date: Sat, 01 Mar 2025 21:13:47 +0000
Message-ID: <386184.c2692422770@nixpkgs.nixlore.dev>
In-Reply-To: <386184@nixpkgs.nixlore.dev>
References: <386184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692422770
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a go at packaging this myself at https://github.com/me-and/nixcfg/blob/main/pkgs/nhgc/package.nix, but I don't think this is suitable for general use until it's had the `NIX_SYSTEM` definition fixed to be able to cope with cross-compilation.

Ideally we'd make use of the `default.nix` that @risicle has already included in the repository, but I've no idea how to do that in nixpkgs without using an import-from-derivation.
