From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Thu, 22 Feb 2024 12:59:30 +0000
Message-ID: <290611.c1959408870@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-1959408870
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Neovide 0.12.2 depends on skia 0.68.0:~~

~~https://github.com/neovide/neovide/blob/4a40294fe8a33a804b52f4843089cbcdfffe4b93/Cargo.toml#L59~~

~~While the derivation pulls in skia 0.67.3:~~

~~https://github.com/NixOS/nixpkgs/blob/2a56c2ca6814a31f8211dad09302398a06acbcdf/pkgs/applications/editors/neovim/neovide/default.nix#L46~~

~~I'll update the derivation sometime today.~~

EDIT: See 3 messages below, that's not it.
