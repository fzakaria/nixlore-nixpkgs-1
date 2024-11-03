From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: error running vimUpdatePlugins
Date: Sun, 03 Nov 2024 18:48:41 +0000
Message-ID: <353044.c2453538537@nixpkgs.nixlore.dev>
In-Reply-To: <353044@nixpkgs.nixlore.dev>
References: <353044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353044#issuecomment-2453538537
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is probably something odd in your nix channels. What if you use the flake version `nix run github:nixos/nixpkgs/nixos-unstable#vimPluginsUpdater` ?
