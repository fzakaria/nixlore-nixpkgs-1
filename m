From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Sat, 03 Aug 2024 20:48:35 +0000
Message-ID: <331560.c2267146362@nixpkgs.nixlore.dev>
In-Reply-To: <331560@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#issuecomment-2267146362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this, btw, I use `nix-build --arg pkgs 'import ./. {}' ./lib/tests/release.nix`, and then again with a custom Nix that sets `NIX_DEBUG` to see the other side.
