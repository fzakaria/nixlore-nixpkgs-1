From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pgvecto.rs
Date: Sun, 17 Dec 2023 19:51:18 +0000
Message-ID: <274509.c1859264170@nixpkgs.nixlore.dev>
In-Reply-To: <274509@nixpkgs.nixlore.dev>
References: <274509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274509#issuecomment-1859264170
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia [cargo-pgrx](pkgs/development/tools/rust/cargo-pgrx/default.nix) is already packaged. One problem that I ran into is that cargo-pgrx is built with rust-stable while pgvecto.rs seems to need to be built with rust-nightly.

@alexmoras you can see how I got pgvecto.rs working in my [flake](https://git.ocjtech.us/jeff/nixos-postgresql).
