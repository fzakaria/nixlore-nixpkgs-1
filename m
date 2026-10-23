From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Fri, 23 Oct 2026 12:03:39 +0000
Message-ID: <357949.c6364434041@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-6364434041
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra jobs [nix:maintenance-2.35:buildStatic.nix-everything.x86_64-linux](https://hydra.nixos.org/job/nix/maintenance-2.35/buildStatic.nix-everything.x86_64-linux) and [nix:maintenance-2.35:buildStatic.nix-everything.aarch64-linux](https://hydra.nixos.org/job/nix/maintenance-2.35/buildStatic.nix-everything.aarch64-linux) now provide built binaries.

However, [nixpkgs:unstable:nixStatic.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/nixStatic.x86_64-linux) and [nixpkgs:unstable:nixStatic.aarch64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/nixStatic.aarch64-linux) still fail to build.
