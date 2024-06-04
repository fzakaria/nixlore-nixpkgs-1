From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 13:33:48 +0000
Message-ID: <317055.c2147551325@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2147551325
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig uses some LLVM tools and libs, but within the corresponding stdenv.
AFAICR, gcc+glibc on Linux and a crafted Darwin plus llvm is used on Apple.

Or anything `darwin.apple_sdk_xyz.callPackage` does.
