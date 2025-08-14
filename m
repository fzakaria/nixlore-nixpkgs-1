From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Thu, 14 Aug 2025 08:17:02 +0000
Message-ID: <373248.c3187430472@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-3187430472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build locally halide with this PR (rebased upon latest `master`). I admit I haven't checked `tests.devShellTools.nixos` which is sourced in `nixpkgs/nixos/tests/docker-tools-nix-shell.nix` - because I hardly believe this PR will have an effect on it.

Hence, I'm merging :tada:.
