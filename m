From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib25519: init at 20240321
Date: Mon, 08 Jul 2024 16:45:24 +0000
Message-ID: <319618.c2214673199@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618#issuecomment-2214673199
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've refactored the patching so that native and cross-compiling work now. Platforms successfully built and basic functionality tested:

- native aarch64 with and without stdenv -> clangStdenv
- native x86_64 with and without stdenv -> clangStdenv
- x86_64 host, cross aarch64-multiplatform with and without stdenv -> clangStdenv
- aarch64-linux host, cross riscv64 with and without stdenv -> clangStdenv
