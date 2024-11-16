From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newsboat requires Rosetta (Intel emulation) on aarch64-darwin
Date: Sat, 16 Nov 2024 03:11:50 +0000
Message-ID: <291013.c2480362644@nixpkgs.nixlore.dev>
In-Reply-To: <291013@nixpkgs.nixlore.dev>
References: <291013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291013#issuecomment-2480362644
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this has been fixed on both unstable and 24.05.  I ran this on an m1 (although one with rosetta enabled):
```
$ nix build github:nixos/nixpkgs/nixos-24.05#newsboat                             
$ file result/bin/.newsboat-wrapped
result/bin/.newsboat-wrapped: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE|HAS_TLV_DESCRIPTORS>
```
