From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc 1.73.0 (cross-compilation)
Date: Fri, 15 Dec 2023 12:13:04 +0000
Message-ID: <271736.c1857788803@nixpkgs.nixlore.dev>
In-Reply-To: <271736@nixpkgs.nixlore.dev>
References: <271736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271736#issuecomment-1857788803
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails, that's why I've kept it open. What no longer fails is building `pkgsCross.aarch64-multiplatform.buildPackages.rustc` (or at least a different variant of the package), that was keeping the NixOS system I'm cross-compiling from building.

I thought it was unlikely people would actually want to cross compile rustc itself to some other architecture instead of directly cross-compiling the actual Rust program they'd want to compile there, that's why I said "I don't know if this is important actually". Maybe I'm wrong considering this has 2 thumbs up :P
