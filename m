From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 11 Jun 2025 14:54:24 +0000
Message-ID: <415566.c2963157947@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2963157947
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, but that’d mean 28.11 and 29.05 would ship with a minimum version of macOS 27 but supporting a macOS platform that it can’t even boot on, right? That seems questionable to me. If we have to go down the `i686-linux` road of building a subset of stuff just for Wine running on Rosetta 2 that’s another matter, but full support in 28.11 seems hard to justify.
