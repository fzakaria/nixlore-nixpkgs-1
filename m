From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-lldb finds wrong source map (from build directory)
Date: Wed, 10 Jul 2024 22:16:33 +0000
Message-ID: <282900.c2221620641@nixpkgs.nixlore.dev>
In-Reply-To: <282900@nixpkgs.nixlore.dev>
References: <282900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282900#issuecomment-2221620641
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like something for this is already in rust:

- https://github.com/rust-lang/rust/pull/87320
- https://doc.rust-lang.org/rustc/command-line-arguments.html#--remap-path-prefix-remap-source-names-in-output

...and this has already been incorporated into nix! https://github.com/NixOS/nixpkgs/blob/ba6e3dc802f4035a3346fc747c2436198ecfa9e9/pkgs/build-support/rust/build-rust-crate/build-crate.nix#L19

Why isn't this working?
