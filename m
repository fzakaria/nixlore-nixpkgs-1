From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Mon, 01 Jul 2024 05:48:54 +0000
Message-ID: <318034.c2199289642@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2199289642
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arocc is starting to work, need to resolve these first:
```
$ ./result/bin/arocc a.c
warning: unknown warning 'l,-dynamic-linker=/nix/store/rk5wpla6c2idpwidmg8a98lm6n92bfxz-glibc-2.39-52/lib/ld-linux-aarch64.so.1' [-Wunknown-warning-option]
error: unknown argument '-B/nix/store/ir9kmbssp0cjrbryjjxkvgyia7f8kzcp-arocc-wrapper-0-unstable-06-01/bin/'
error: unknown argument '-L/nix/store/rk5wpla6c2idpwidmg8a98lm6n92bfxz-glibc-2.39-52/lib'
```
