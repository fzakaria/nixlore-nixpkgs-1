From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Mon, 24 Jun 2024 07:34:34 +0000
Message-ID: <318674.c2185811720@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2185811720
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "most correct" thing is probably to do something like point the build process at `pkgsCross.wasi32.stdenv.cc` for its wasm compiler

It's generally @Ericson2314's and my intention that pkgsCross shouldn't really be used in this way, within a package.  It's intended to be a convenience for using Nixpkgs, not use in packages, where it causes performance and layering problems.
