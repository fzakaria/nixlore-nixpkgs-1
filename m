From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive (again)
Date: Wed, 14 Aug 2024 13:54:59 +0000
Message-ID: <329747.c2288826976@nixpkgs.nixlore.dev>
In-Reply-To: <329747@nixpkgs.nixlore.dev>
References: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747#issuecomment-2288826976
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 it seems that the problem either wasn't fixed or has resurfaced again?

I was able to reproduce the exact same error with
```sh
nix run github:nixos/nixpkgs/a58bc8ad779655e790115244571758e8de055e3d#plasma5Packages.kdenlive
```
and
```sh
nix run github:nixos/nixpkgs/a58bc8ad779655e790115244571758e8de055e3d#kdePackages.kdenlive
```
(where `a58bc8ad...` is the latest revision of `nixpkgs/nixos-unstable` at the moment of writing this)
