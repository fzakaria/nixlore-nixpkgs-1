From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Sat, 25 Nov 2023 02:34:32 +0000
Message-ID: <265121.c1826192925@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1826192925
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball here's the links

[make-derivation.nix: lib.warn if drv.__spliced missing](https://github.com/NixOS/nixpkgs/pull/263082)

[bash: avoid using unspliced dependency](https://github.com/NixOS/nixpkgs/pull/265162)
