From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mingw-w64 Packages
Date: Tue, 14 May 2024 05:08:05 +0000
Message-ID: <310055.c2109295249@nixpkgs.nixlore.dev>
In-Reply-To: <310055@nixpkgs.nixlore.dev>
References: <310055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310055#issuecomment-2109295249
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we already have this?

https://github.com/NixOS/nixpkgs/blob/c5e1cf1c936259e31c91d68624c196e40d173046/lib/systems/examples.nix#L310-L321
https://github.com/NixOS/nixpkgs/blob/605cf9d8b00e662ea1e897b8d7cc7aa4003e0b5e/pkgs/os-specific/windows/mingw-w64/default.nix#L8-L17

I.e. `pkgsCross.mingwW64.hello` should cross-compile to 64-bit Windows via mingw-w64.
