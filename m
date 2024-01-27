From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsclite: move binaries, polkit, systemd files to out, move libraries to lib
Date: Sat, 27 Jan 2024 18:54:51 +0000
Message-ID: <283452.r1847179543@nixpkgs.nixlore.dev>
In-Reply-To: <283452@nixpkgs.nixlore.dev>
References: <283452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283452#pullrequestreview-1847179543
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs/development/tools/global-platform-pro/default.nix
1:{ lib, stdenv, fetchFromGitHub, jdk8, maven, makeWrapper, jre8_headless, pcsclite, proot, zlib }:
50:      --prefix LD_LIBRARY_PATH : "${pcsclite.out}/lib"
```
There is another reference require fixing.
