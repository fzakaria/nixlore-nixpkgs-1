From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Fri, 17 Jan 2025 22:14:13 +0000
Message-ID: <374642.c2599299949@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#issuecomment-2599299949
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't move it over to `pkgs/by-name`, it's part of `python3Packages` and _must_ be defined in `python-packages.nix`.
