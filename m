From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Mon, 02 Jun 2025 19:06:43 +0000
Message-ID: <412763.c2932083646@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2932083646
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't there already a `hostPlatform.rust.platform.arch`? See https://github.com/NixOS/nixpkgs/blob/b589370df0182ef46fc4ec27e3dc65682120519b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix#L146 it was added with https://github.com/NixOS/nixpkgs/pull/233628

Doesn't that do the right setup? I am not very much into rust, but remembered that there was something when I did build some x86_64-v3 binaries
