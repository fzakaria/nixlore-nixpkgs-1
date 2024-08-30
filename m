From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.6 -> 0.8.7
Date: Fri, 30 Aug 2024 18:13:13 +0000
Message-ID: <338258.c2322092341@nixpkgs.nixlore.dev>
In-Reply-To: <338258@nixpkgs.nixlore.dev>
References: <338258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338258#issuecomment-2322092341
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--skip=...` check arguments found by removing them all, running `env NIX_PATH=$PWD nix-env -f <nixpkgs> -i meli` again, and adding back `--skip=...` arguments for the failing tests.
There might be ways to make these tests pass, but I did not investigate further.  If someone more familiar with Nix, Rust or meli wants to take a look, that would be good.

Switched to `fetchpatch` following advice in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches.
