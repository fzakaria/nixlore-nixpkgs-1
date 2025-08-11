From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-ndk: does not work with virtual workspaces
Date: Mon, 11 Aug 2025 16:41:30 +0000
Message-ID: <425311.c3175841054@nixpkgs.nixlore.dev>
In-Reply-To: <425311@nixpkgs.nixlore.dev>
References: <425311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425311#issuecomment-3175841054
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing the `cargo-ndk` package in shell.nix with `(import (builtins.fetchTarball "https://github.com/r-ryantm/nixpkgs/archive/fe53b803a6c754a8e037f34e2a44f6645ea0b694.tar.gz") {}).cargo-ndk` (from #429707) is a workaround.
