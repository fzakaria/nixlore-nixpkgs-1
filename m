From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: single entry point for test runners (ofborg, hydra, github actions, etc)
Date: Mon, 10 Jun 2024 00:23:08 +0000
Message-ID: <272591.c2156922537@nixpkgs.nixlore.dev>
In-Reply-To: <272591@nixpkgs.nixlore.dev>
References: <272591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272591#issuecomment-2156922537
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nixos/nixpkgs/blob/2b4e18f3d4a7b80af21b640c0970f83b34efceff/lib/tests/release.nix#L27 This line of code referencing this issue is broken because it doesn't pass through pkgs, which then gets reimported, which then in turn explodes if running in pure eval mode.
