From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a Nixpkgs system for non-NixOS Linux and NetBSD
Date: Tue, 25 Jun 2024 14:10:36 +0000
Message-ID: <306038.c2189072086@nixpkgs.nixlore.dev>
In-Reply-To: <306038@nixpkgs.nixlore.dev>
References: <306038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306038#issuecomment-2189072086
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be reopened? I'd just want to compile binaries for traditional linux distros.
Can I somehow use "unwrapped" GCC/Clang for this?
This is in the same way as the MinGW and GHC platforms where they don't have Nix stores.

Here's what I'm using now, although it's very tedious to set for all packages I'm using:
```
export NIX_LDFLAGS="-dynamic-linker=/usr/lib/ld-linux-x86-64.so.2"
export NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu=1
```
