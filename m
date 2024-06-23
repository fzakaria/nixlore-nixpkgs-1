From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 16:54:11 +0000
Message-ID: <320122.rc1650128320@nixpkgs.nixlore.dev>
In-Reply-To: <320122.rc1650096138@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev> <320122.rc1650096138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#discussion_r1650128320
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/darwin.nix b/pkgs/by-name/pc/pcsx2/darwin.nix

@afh Imho,  It would make this package harder to maintain - I would make it compile from source only if it's supported on both `aarch64-darwin` and `x86_64-darwin`.

I also expect `x86_64-darwin` to slowly lose traction and disappear, so any effort towards that architecture could potentially become a waste of maintainers' time.

This is just my personal opinion, and up to debate: I expect plenty of new Nix adopter to be on `aarch64-darwin`, rather than `x86_64-darwin`.
