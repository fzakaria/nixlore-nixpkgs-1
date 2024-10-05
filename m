From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Sat, 05 Oct 2024 09:19:02 +0000
Message-ID: <345611.c2394993096@nixpkgs.nixlore.dev>
In-Reply-To: <345611@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#issuecomment-2394993096
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` is generated automatically. Code generation is done by [cabal2nix](https://github.com/nixos/cabal2nix) which would need to be adjusted if anything. I don't think changing generation there is a good thing. cabal2nix generally just resolves names and requires the user to pass in a compatible version of each dependency, so it would be bizarre for it to decide that every webkit user shall henceforth pull in webkitgtk 4.
