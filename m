From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: allow passing in cargoDeps
Date: Thu, 12 Sep 2024 09:49:11 +0000
Message-ID: <340798.c2345790019@nixpkgs.nixlore.dev>
In-Reply-To: <340798@nixpkgs.nixlore.dev>
References: <340798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340798#issuecomment-2345790019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derp 🤦🏼 I found the commit which I dropped by accident while rebasing https://github.com/NixOS/nixpkgs/commit/4f4c193117233e103c627dcb42cae9a0a278599c

> Are you sure you don't mean to use wezterm.cargoDeps (or wezterm.passthru.cargoDeps) in it?

In essence I want this but it fails on https://github.com/nixos/nixpkgs/blob/bcbfad30628c60e310e5f7c95436de2f0c05921e/pkgs/build-support/rust/build-rust-package/default.nix#L62-L64

Maybe that should be extended instead?
