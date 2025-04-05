From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: 2.18.2 -> 2.27.2
Date: Sat, 05 Apr 2025 08:22:47 +0000
Message-ID: <394875.c2780575573@nixpkgs.nixlore.dev>
In-Reply-To: <394875@nixpkgs.nixlore.dev>
References: <394875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394875#issuecomment-2780575573
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran successful build on `aarch64-darwin`
```
nix-build --argstr system aarch64-darwin -A tiledb
file ./result/lib/libtiledb.dylib
./result/lib/libtiledb.dylib: Mach-O 64-bit arm64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|BINDS_TO_WEAK|NO_REEXPORTED_DYLIBS>
```
