From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sat, 15 Jun 2024 05:59:42 +0000
Message-ID: <319153.c2169148911@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2169148911
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What systems are these? It looks to me from lib/systems/default.nix that every system should have that set.
>
> https://github.com/nix-community/crate2nix/blob/cf034861fdc4e091fc7c5f01d6c022dc46686cf1/sample_projects/empty_cross/default.nix#L11
```
nix-repl> (import <nixpkgs> { crossSystem.config = "riscv32-unknown-none-elf"; }).stdenv.hostPlatform.extensions.staticLibrary
".a"
```
