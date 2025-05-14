From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Wed, 14 May 2025 07:38:57 +0000
Message-ID: <406909.c2879068758@nixpkgs.nixlore.dev>
In-Reply-To: <406909@nixpkgs.nixlore.dev>
References: <406909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406909#issuecomment-2879068758
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ` nix-build --arg pkgs '(import ./ci/. {}).pkgs' ./lib/tests/release.nix`

You can run those via `nix-build ci -A lib-tests`, too. :sunglasses: 

Or just `nix-build ci` to run a few more as well.
