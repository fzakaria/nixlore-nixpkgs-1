From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aspect-cli
Date: Tue, 18 Jun 2024 10:26:06 +0000
Message-ID: <320309.c2175757033@nixpkgs.nixlore.dev>
In-Reply-To: <320309@nixpkgs.nixlore.dev>
References: <320309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320309#issuecomment-2175757033
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably possible to build this (maybe even by mostly copying from [how bazelisk is built](https://github.com/NixOS/nixpkgs/blob/5c65f9166181c321f2c940e0b39ef628d178e655/pkgs/development/tools/bazelisk/default.nix#L4)). However, I would assume that it does not work on NixOS (just like Bazelisk), since it downloads a "vanilla" Bazel distribution (instead of using Bazel from nixpkgs).
